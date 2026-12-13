/* provenance: ours. closure_claim = 0.
 * LAND-SCALE-0 r28 rule 3: the store keeps one in-process sqlite connection
 * with prepared statements; no process round trip per key. This shim binds
 * the system libsqlite3 into the Lean runtime. Single-statement queries are
 * prepared once per connection and reused through a clock-hand cache;
 * multi-statement batches are prepared statement by statement off the tail,
 * matching the sqlite3 CLI's batch loop. Rows print exactly as the CLI
 * printed them: one row per line, columns separated by the caller's byte
 * (the store's batch path used tab, its sessions used pipe), blob columns
 * hex-encoded inside the SQL by sqlite's own hex(), NULL empty. */
#include <lean/lean.h>
#if defined(__has_include)
#  if __has_include(<sqlite3.h>)
#    include <sqlite3.h>
#  else
#    include "../../../sql/run/sqlite3_rsd.h"
extern int sqlite3_busy_timeout(sqlite3*, int);
extern int sqlite3_get_autocommit(sqlite3*);
extern int sqlite3_stmt_readonly(sqlite3_stmt*);
extern int sqlite3_clear_bindings(sqlite3_stmt*);
extern int sqlite3_bind_parameter_count(sqlite3_stmt*);
#  endif
#else
#  include <sqlite3.h>
#endif
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define RSQLITE_MAX_CONN 16
#define RSQLITE_STMT_CACHE 64

typedef struct {
  sqlite3 *db;
  sqlite3_stmt *stmts[RSQLITE_STMT_CACHE];
  char *sqls[RSQLITE_STMT_CACHE];
  uint32_t hand;
} rsqlite_conn;

static rsqlite_conn rsqlite_conns[RSQLITE_MAX_CONN];

static lean_obj_res rsqlite_err(const char *what, const char *detail) {
  size_t n = strlen(what) + strlen(detail) + 2;
  char *buf = (char *)malloc(n);
  snprintf(buf, n, "%s%s", what, detail);
  lean_object *msg = lean_mk_string(buf);
  free(buf);
  return lean_io_result_mk_error(lean_mk_io_user_error(msg));
}

/* Lean side: @[extern "rsqlite_open"] (path : @& String) (readOnly : Bool) : IO UInt64 */
lean_obj_res rsqlite_open(lean_obj_arg pathObj, uint8_t readOnly, lean_obj_arg world) {
  (void)world;
  const char *path = lean_string_cstr(pathObj);
  for (int i = 0; i < RSQLITE_MAX_CONN; i++) {
    if (rsqlite_conns[i].db == NULL) {
      sqlite3 *db = NULL;
      int flags = readOnly ? (SQLITE_OPEN_READONLY | SQLITE_OPEN_FULLMUTEX)
                           : (SQLITE_OPEN_READWRITE | SQLITE_OPEN_CREATE | SQLITE_OPEN_FULLMUTEX);
      int rc = sqlite3_open_v2(path, &db, flags, NULL);
      if (rc != SQLITE_OK) {
        const char *msg = db ? sqlite3_errmsg(db) : "out of memory";
        lean_obj_res r = rsqlite_err("rsqlite_open: ", msg);
        if (db) sqlite3_close(db);
        return r;
      }
      sqlite3_busy_timeout(db, 5000);
      memset(&rsqlite_conns[i].stmts, 0, sizeof(rsqlite_conns[i].stmts));
      memset(&rsqlite_conns[i].sqls, 0, sizeof(rsqlite_conns[i].sqls));
      rsqlite_conns[i].hand = 0;
      rsqlite_conns[i].db = db;
      return lean_io_result_mk_ok(lean_box_uint64((uint64_t)(i + 1)));
    }
  }
  return rsqlite_err("rsqlite_open: ", "connection table full");
}

/* @[extern "rsqlite_close"] (h : UInt64) : IO Unit */
lean_obj_res rsqlite_close(uint64_t h, lean_obj_arg world) {
  (void)world;
  if (h == 0 || h > RSQLITE_MAX_CONN) return lean_io_result_mk_ok(lean_box(0));
  rsqlite_conn *c = &rsqlite_conns[h - 1];
  if (c->db != NULL) {
    for (int i = 0; i < RSQLITE_STMT_CACHE; i++) {
      if (c->stmts[i]) sqlite3_finalize(c->stmts[i]);
      free(c->sqls[i]);
      c->stmts[i] = NULL;
      c->sqls[i] = NULL;
    }
    sqlite3_close(c->db);
    c->db = NULL;
  }
  return lean_io_result_mk_ok(lean_box(0));
}

static rsqlite_conn *rsqlite_conn_of(uint64_t h) {
  if (h == 0 || h > RSQLITE_MAX_CONN) return NULL;
  rsqlite_conn *c = &rsqlite_conns[h - 1];
  return c->db ? c : NULL;
}

static sqlite3_stmt *rsqlite_cache_lookup(rsqlite_conn *c, const char *sql, size_t len) {
  for (int i = 0; i < RSQLITE_STMT_CACHE; i++) {
    if (c->sqls[i] && strlen(c->sqls[i]) == len && memcmp(c->sqls[i], sql, len) == 0) {
      sqlite3_reset(c->stmts[i]);
      sqlite3_clear_bindings(c->stmts[i]);
      return c->stmts[i];
    }
  }
  return NULL;
}

static int rsqlite_cache_insert(rsqlite_conn *c, const char *sql, size_t len, sqlite3_stmt *st) {
  char *copy = (char *)malloc(len + 1);
  if (!copy) return 0;
  uint32_t slot = c->hand;
  c->hand = (c->hand + 1) % RSQLITE_STMT_CACHE;
  if (c->stmts[slot]) sqlite3_finalize(c->stmts[slot]);
  free(c->sqls[slot]);
  c->sqls[slot] = copy;
  memcpy(c->sqls[slot], sql, len);
  c->sqls[slot][len] = 0;
  c->stmts[slot] = st;
  return 1;
}

typedef struct {
  char *buf;
  size_t len, cap;
  int oom;
} rsqlite_out;

static void rsqlite_out_init(rsqlite_out *o) {
  o->cap = 8192; o->len = 0;
  o->buf = (char *)malloc(o->cap);
  o->oom = o->buf == NULL;
}
static void rsqlite_out_need(rsqlite_out *o, size_t extra) {
  if (o->oom) return;
  size_t need = o->len + extra + 1;
  if (need > o->cap) {
    while (need > o->cap) o->cap *= 2;
    char *nb = (char *)realloc(o->buf, o->cap);
    if (!nb) { o->oom = 1; return; }
    o->buf = nb;
  }
}
static void rsqlite_out_put(rsqlite_out *o, const char *p, size_t n) {
  rsqlite_out_need(o, n);
  if (o->oom) return;
  memcpy(o->buf + o->len, p, n);
  o->len += n;
}
static void rsqlite_out_ch(rsqlite_out *o, char ch) {
  rsqlite_out_need(o, 1);
  if (o->oom) return;
  o->buf[o->len++] = ch;
}

/* step one statement, appending its rows to out; returns SQLITE_xxx */
static int rsqlite_step_rows(sqlite3_stmt *st, char sep, rsqlite_out *out) {
  int ncol = sqlite3_column_count(st);
  int rc;
  while ((rc = sqlite3_step(st)) == SQLITE_ROW) {
    for (int col = 0; col < ncol; col++) {
      if (col) rsqlite_out_ch(out, sep);
      const unsigned char *txt = sqlite3_column_text(st, col);
      if (txt) rsqlite_out_put(out, (const char *)txt, strlen((const char *)txt));
    }
    rsqlite_out_ch(out, '\n');
    if (out->oom) { sqlite3_reset(st); return SQLITE_NOMEM; }
  }
  return rc;
}

/* @[extern "rsqlite_run"] (h : UInt64) (sql : @& String) (sep : UInt8) : IO String
   Runs the batch: every statement in order, all rows appended in order,
   columns separated by sep. Byte-compatible with the CLI batch for the
   store's inputs. Single-statement queries reuse a cached preparation. */
static lean_obj_res rsqlite_batch(uint64_t h, b_lean_obj_arg sqlObj, uint8_t sep, lean_obj_arg world, int query) {
  (void)world;
  rsqlite_conn *c = rsqlite_conn_of(h);
  if (!c) return rsqlite_err("rsqlite_run: ", "closed connection");
  const char *sql = lean_string_cstr(sqlObj);
  rsqlite_out out;
  rsqlite_out_init(&out);
  if (out.oom) return rsqlite_err("rsqlite_run: ", "out of memory");

  /* Old store batches begin with the CLI's stop-on-error directive. */
  const char *tail = strncmp(sql, ".bail on\n", 9) == 0 ? sql + 9 : sql;
  int entered_autocommit = sqlite3_get_autocommit(c->db);
  lean_object *failure = NULL;
  while (*tail) {
    /* skip whitespace and semicolons */
    while (*tail == ' ' || *tail == '\t' || *tail == '\n' || *tail == '\r' || *tail == ';') tail++;
    if (!*tail) break;

    /* detect single-statement batch covering the whole remaining text */
    sqlite3_stmt *st = NULL;
    const char *next = NULL;
    sqlite3_stmt *cached = rsqlite_cache_lookup(c, tail, strlen(tail));
    int from_cache = 0;
    if (cached) {
      st = cached;
      from_cache = 1;
      next = tail + strlen(tail);
    } else {
      int rc = sqlite3_prepare_v2(c->db, tail, -1, &st, &next);
      if (rc != SQLITE_OK) {
        failure = rsqlite_err("rsqlite_run: ", sqlite3_errmsg(c->db));
        break;
      }
      if (st == NULL) { tail = next; continue; }
      /* cache only when this statement is the whole batch */
      const char *rest = next;
      while (*rest == ' ' || *rest == '\t' || *rest == '\n' || *rest == '\r' || *rest == ';') rest++;
      if (!*rest) {
        from_cache = rsqlite_cache_insert(c, tail, strlen(tail), st);
      }
    }
    /* The read API may need a WAL writer connection. Apply the same
       statement check there, including for cached and later statements. */
    if (query && !sqlite3_stmt_readonly(st)) {
      if (from_cache) sqlite3_reset(st);
      else sqlite3_finalize(st);
      failure = rsqlite_err("rsqlite_query: ", "expected read-only statement");
      break;
    }
    int rc = rsqlite_step_rows(st, (char)sep, &out);
    if (rc != SQLITE_DONE) {
      const char *detail = rc == SQLITE_NOMEM ? "out of memory" : sqlite3_errmsg(c->db);
      failure = rsqlite_err("rsqlite_run: ", detail);
    }
    if (from_cache) sqlite3_reset(st);
    else sqlite3_finalize(st);
    if (failure) break;
    tail = next;
  }
  if (!failure) {
    rsqlite_out_ch(&out, 0);
    if (out.oom) failure = rsqlite_err("rsqlite_run: ", "out of memory");
  }
  if (failure) {
    /* A failed batch owns any transaction it opened on an idle connection. */
    if (entered_autocommit && !sqlite3_get_autocommit(c->db))
      sqlite3_exec(c->db, "ROLLBACK", NULL, NULL, NULL);
    free(out.buf);
    return failure;
  }
  lean_object *res = lean_mk_string_from_bytes(out.buf, out.len ? out.len - 1 : 0);
  free(out.buf);
  return lean_io_result_mk_ok(res);
}

lean_obj_res rsqlite_run(uint64_t h, b_lean_obj_arg sql, uint8_t sep, lean_obj_arg world) {
  return rsqlite_batch(h, sql, sep, world, 0);
}

lean_obj_res rsqlite_query(uint64_t h, b_lean_obj_arg sql, uint8_t sep, lean_obj_arg world) {
  return rsqlite_batch(h, sql, sep, world, 1);
}

static const char *rsqlite_prepare_single(rsqlite_conn *c, const char *sql,
                                           sqlite3_stmt **st) {
  size_t len = strlen(sql);
  *st = rsqlite_cache_lookup(c, sql, len);
  if (*st) return NULL;

  const char *rest = NULL;
  int rc = sqlite3_prepare_v2(c->db, sql, -1, st, &rest);
  if (rc != SQLITE_OK) return sqlite3_errmsg(c->db);
  while (*rest == ' ' || *rest == '\t' || *rest == '\n' || *rest == '\r' || *rest == ';') rest++;
  if (!*st || *rest) {
    if (*st) sqlite3_finalize(*st);
    return "expected one statement";
  }
  if (!rsqlite_cache_insert(c, sql, len, *st)) {
    sqlite3_finalize(*st);
    return "out of memory";
  }
  return NULL;
}

/* Run a single prepared statement for each argument row. The caller holds
   the connection lock and supplies the transaction for a write batch. */
lean_obj_res rsqlite_run_bound(uint64_t h, b_lean_obj_arg sqlObj,
                              b_lean_obj_arg batch, uint8_t sep, lean_obj_arg world) {
  (void)world;
  if (lean_array_size(batch) == 0) return lean_io_result_mk_ok(lean_mk_string(""));
  rsqlite_conn *c = rsqlite_conn_of(h);
  if (!c) return rsqlite_err("rsqlite_run_bound: ", "closed connection");

  sqlite3_stmt *st = NULL;
  const char *prepare_error = rsqlite_prepare_single(c, lean_string_cstr(sqlObj), &st);
  if (prepare_error) return rsqlite_err("rsqlite_run_bound: ", prepare_error);

  rsqlite_out out;
  rsqlite_out_init(&out);
  size_t arity = (size_t)sqlite3_bind_parameter_count(st);
  for (size_t i = 0; i < lean_array_size(batch); i++) {
    b_lean_obj_arg args = lean_array_get_core(batch, i);
    const char *detail = NULL;
    if (lean_array_size(args) != arity) {
      detail = "parameter count mismatch";
    } else {
      int rc = SQLITE_OK;
      for (size_t j = 0; j < arity && rc == SQLITE_OK; j++) {
        b_lean_obj_arg value = lean_array_get_core(args, j);
        rc = sqlite3_bind_text64(st, (int)j + 1, lean_string_cstr(value),
                                 (sqlite3_uint64)(lean_string_size(value) - 1),
                                 SQLITE_TRANSIENT, SQLITE_UTF8);
      }
      if (rc == SQLITE_OK) {
        rc = rsqlite_step_rows(st, (char)sep, &out);
        if (rc == SQLITE_DONE) rc = SQLITE_OK;
      }
      if (rc != SQLITE_OK) detail = rc == SQLITE_NOMEM ? "out of memory" : sqlite3_errmsg(c->db);
    }
    if (detail) {
      lean_obj_res error = rsqlite_err("rsqlite_run_bound: ", detail);
      sqlite3_reset(st);
      sqlite3_clear_bindings(st);
      free(out.buf);
      return error;
    }
    sqlite3_reset(st);
    sqlite3_clear_bindings(st);
  }
  rsqlite_out_ch(&out, 0);
  if (out.oom) {
    free(out.buf);
    return rsqlite_err("rsqlite_run_bound: ", "out of memory");
  }
  lean_object *res = lean_mk_string_from_bytes(out.buf, out.len - 1);
  free(out.buf);
  return lean_io_result_mk_ok(res);
}
