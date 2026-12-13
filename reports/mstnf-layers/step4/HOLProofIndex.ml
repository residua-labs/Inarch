(* Export source proof incidence directly from the pinned HOL Light index.
   One row per Marshal record, including the records omitted by hol2dk part.
   HDP2 | u32be count | (used:u8, rule:u8, arity:u8, u32be targets...)*.
   Bit 7 of rule records an empty term/type instantiation. *)
open Fusion

let export base out =
  Xproof.read_pos base;
  Xproof.read_use base;
  let positions = !Xproof.prf_pos and last_use = !Xproof.last_use in
  let count = Array.length positions in
  if Array.length last_use <> count then failwith "HOL use/position length";
  output_string out "HDP2";
  output_binary_int out count;
  let emitted = ref 0 and arcs = ref 0 in
  In_channel.with_open_bin (base ^ ".prf") (fun input ->
    Array.iteri (fun id offset ->
      if pos_in input <> offset then
        failwith (Printf.sprintf "HOL proof offset at %d" id);
      let (Proof (theorem, content) as record) = input_value input in
      if index_of theorem <> id then
        failwith (Printf.sprintf "HOL record identity at %d" id);
      let deps = Xlib.deps record in
      let used = last_use.(id) >= 0 in
      if used then incr emitted;
      output_byte out (Bool.to_int used);
      let flag = match content with Pinst (_, []) | Pinstt (_, []) -> 128 | _ -> 0 in
      output_byte out (Xlib.code_of_proof record lor flag);
      output_byte out (List.length deps);
      List.iter (fun dep ->
        if dep < 0 || dep >= id || (used && last_use.(dep) < 0) then
          failwith (Printf.sprintf "HOL proof edge %d -> %d" id dep);
        incr arcs;
        output_binary_int out dep) deps) positions;
    if In_channel.input_byte input <> None then failwith "trailing HOL record");
  Printf.printf "HOL_SOURCE_INDEX records=%d used=%d arcs=%d\n%!" count !emitted !arcs

let () =
  if Array.length Sys.argv <> 3 then failwith "usage: HOLProofIndex BASE OUTPUT";
  Out_channel.with_open_bin Sys.argv.(2) (export Sys.argv.(1))
