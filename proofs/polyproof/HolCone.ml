(* Indexed export using hol2dk at 7f0da9630ea948628f9c5f49829d18df6a7073ee. *)
open Fusion

let read_signature base =
  let input = open_in_bin (base ^ ".sig") in
  Fun.protect ~finally:(fun () -> close_in input) (fun () ->
    the_type_constants := List.rev (input_value input);
    the_term_constants := ("el", aty) :: List.rev (input_value input);
    the_axioms := List.rev (input_value input);
    the_definitions := List.rev (input_value input));
  Xlib.update_map_const_typ_vars_pos ();
  Xlib.update_reserved ()

let proof id =
  if id < 0 || id >= Array.length !Xproof.prf_pos then
    failwith (Printf.sprintf "hol_index_missing_record %d" id);
  let (Proof (theorem, _) as record) = Xproof.proof_at id in
  if index_of theorem <> id then
    failwith (Printf.sprintf "hol_index_record_mismatch %d %d" id (index_of theorem));
  record

let named_ids path =
  let names = Hashtbl.create 4096 in
  In_channel.with_open_text path (fun input ->
    In_channel.fold_lines (fun previous row ->
      match String.split_on_char '\t' row with
      | [raw; name] ->
          let id = int_of_string raw in
          if id <= previous || string_of_int id <> raw || name = "" ||
             id >= Array.length !Xproof.prf_pos then
            failwith ("hol_index_invalid_named_row " ^ row);
          Hashtbl.add names id ();
          id
      | _ -> failwith ("hol_index_invalid_named_row " ^ row)) (-1) input |> ignore);
  names

let sorted_ids records =
  Hashtbl.to_seq_keys records |> List.of_seq |> List.sort Int.compare

let dependencies id =
  let deps = Xlib.deps (proof id) in
  List.iter (fun dep ->
    if dep < 0 || dep >= id then
      failwith (Printf.sprintf "hol_index_invalid_edge %d %d" id dep)) deps;
  deps

let cone roots names edges =
  let selected = Hashtbl.create 256 in
  let cuts = Hashtbl.create 32 in
  let rec visit = function
    | [] -> ()
    | id :: rest when Hashtbl.mem selected id -> visit rest
    | id :: rest when Hashtbl.mem names id && not (List.mem id roots) ->
        Hashtbl.replace cuts id ();
        visit rest
    | id :: rest ->
        Hashtbl.add selected id ();
        visit (List.rev_append (edges id) rest)
  in
  visit roots;
  sorted_ids selected, sorted_ids cuts

let plan_shards root names limit output =
  if limit < 1 then failwith "hol_partition_limit";
  let baseline, external_cuts = cone [root] names dependencies in
  let edges_by_id = Hashtbl.create (List.length baseline) in
  List.iter (fun id -> Hashtbl.add edges_by_id id (dependencies id)) baseline;
  let edges id = Hashtbl.find edges_by_id id in
  let cuts = Hashtbl.copy names in
  let count id =
    let records, _ = cone [id] cuts edges in
    List.length records in
  let rec split id =
    if count id > limit then (
      let _, cut = edges id
        |> List.filter (fun dep -> not (Hashtbl.mem cuts dep))
        |> List.map (fun dep -> count dep, dep)
        |> List.fold_left max (0, -1) in
      if cut < 0 then failwith "hol_partition_limit";
      Hashtbl.add cuts cut ();
      split id) in
  List.iter split baseline;
  let parts = Hashtbl.create 32 in
  let records = Hashtbl.create (List.length baseline) in
  let premises = Hashtbl.create (List.length external_cuts) in
  let rec collect = function
    | [] -> ()
    | id :: rest when Hashtbl.mem parts id -> collect rest
    | id :: rest ->
        let retained, frontier = cone [id] cuts edges in
        let count = List.length retained in
        if count > limit then failwith "hol_partition_exceeded";
        List.iter (fun dep -> Hashtbl.replace records dep ()) retained;
        let local = List.filter (fun dep ->
          if Hashtbl.mem names dep then (
            Hashtbl.replace premises dep ();
            false)
          else true) frontier in
        Hashtbl.add parts id (count, frontier);
        collect (List.rev_append local rest) in
  collect [root];
  if sorted_ids records <> baseline || sorted_ids premises <> external_cuts then
    failwith "hol_partition_extent";
  let maximum = Hashtbl.fold (fun _ (count, _) n -> max n count) parts 0 in
  Out_channel.with_open_text (output ^ "_plan.tsv") (fun out ->
    List.iter (fun id ->
      let count, frontier = Hashtbl.find parts id in
      Printf.fprintf out "%d\t%d\t%s\n" id count
        (String.concat "," (List.map string_of_int frontier))) (sorted_ids parts));
  Printf.printf "HOL_SHARD_PLAN root=%d records=%d parts=%d max_records=%d\n%!"
    root (List.length baseline) (Hashtbl.length parts) maximum

let () =
  if Array.length Sys.argv < 4 then
    failwith "usage: HolCone BASE RECORD_ID OUTPUT_BASE [--named NAMES.tsv] [TYPE_WITNESS_ID ...] or --named NAMES.tsv --plan MAX_RECORDS";
  let base = Sys.argv.(1) in
  let root = int_of_string Sys.argv.(2) in
  let output = Sys.argv.(3) in
  let args = Array.sub Sys.argv 4 (Array.length Sys.argv - 4) |> Array.to_list in
  let catalogue, limit, witnesses = match args with
    | ["--named"; names; "--plan"; limit] -> Some names, Some (int_of_string limit), []
    | "--named" :: names :: rest -> Some names, None, List.map int_of_string rest
    | rest -> None, None, List.map int_of_string rest in
  read_signature base;
  Xproof.read_pos base;
  Xproof.init_proof_reading base;
  Fun.protect ~finally:(fun () -> close_in !Xproof.ic_prf) (fun () ->
    let names = match catalogue with
      | None -> Hashtbl.create 0
      | Some path ->
          let names = named_ids path in
          if not (Hashtbl.mem names root) then
            failwith (Printf.sprintf "hol_index_unnamed_root %d" root);
          names in
    match limit with
    | Some bound -> plan_shards root names bound output
    | None ->
        let ids, cuts = cone (root :: witnesses) names dependencies in
        let cut_set = Hashtbl.create (List.length cuts) in
        List.iter (fun id -> Hashtbl.add cut_set id ()) cuts;
        Xdk.cur_part := Some 1;
        Xdk.export (output ^ "_proofs") (fun out ->
          List.iter (fun id ->
            if Hashtbl.mem cut_set id then Xdk.theorem_as_axiom true out id (proof id)
            else Xdk.theorem out id (proof id)) (List.merge Int.compare ids cuts));
        Xdk.export_term_abbrevs output;
        Xdk.export_type_abbrevs output;
        Out_channel.with_open_text (output ^ "_ids.tsv") (fun out ->
          List.iter (Printf.fprintf out "%d\n") ids);
        match catalogue with
        | None -> Printf.printf "HOL_CONE_EXPORT root=%d proofs=%d\n%!" root (List.length ids)
        | Some _ ->
            Out_channel.with_open_text (output ^ "_cuts.tsv") (fun out ->
              List.iter (Printf.fprintf out "%d\n") cuts);
            Printf.printf "HOL_SHARD_EXPORT root=%d proofs=%d premises=%d\n%!"
              root (List.length ids) (List.length cuts))
