open Lang.Il
open Lang.Il.Case

let number : Yojson.Safe.t -> Value.t = function
  | `Int i -> Value.int (Bigint.of_int i)
  | `Intlit s -> Value.int (Bigint.of_string s)
  | _ -> failwith "expected integer"

let integer n = case_v ~var:"value" [tag "INT"; arg (number n)]

let rec decode = function
  | `List [`String "int"; n] -> integer n
  | `List [`String "add"; a; b] ->
      case_v ~var:"expr" [arg (decode a); op "+"; arg (decode b)]
  | _ -> failwith "invalid expression"

let error filename msg =
  Error (Spectec.Error.TaskParseError (Common.Location.Unknown, filename ^ ": " ^ msg))

let parse_string ~filename s =
  try Ok [decode (Yojson.Safe.from_string s)]
  with Yojson.Json_error msg | Failure msg -> error filename msg

let parse_file filename =
  try parse_string ~filename (In_channel.with_open_bin filename In_channel.input_all)
  with Sys_error msg -> error filename msg
