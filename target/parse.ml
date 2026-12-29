open Lang.Il
open Lang.Il.Case

let number : Yojson.Safe.t -> Value.t = function
  | `Int i -> Value.int (Bigint.of_int i)
  | `Intlit s -> Value.int (Bigint.of_string s)
  | _ -> failwith "expected integer"

let literal name payload = case_v ~var:"value" [tag name; arg payload]

let unary name operand =
  match name with
  | "uadd" | "usub" | "invert" ->
      let unop = case_v ~var:"unop" [kw (String.uppercase_ascii name)] in
      case_v ~var:"expr" [arg unop; arg operand]
  | _ -> failwith "invalid unary operator"

let binary_operator = function
  | ("add" | "sub" | "mult" | "floordiv" | "mod"
    | "bitand" | "bitor" | "bitxor" | "lshift" | "rshift") as name ->
      kw (String.uppercase_ascii name)
  | _ -> failwith "invalid binary operator"

let binary name left right =
  let binop = case_v ~var:"binop" [binary_operator name] in
  case_v ~var:"expr" [arg binop; arg left; arg right]

let rec decode = function
  | `List [`String "int"; n] -> literal "INT" (number n)
  | `List [`String "bool"; `Bool b] -> literal "Bool" (Value.bool b)
  | `List [`String "unop"; `String name; operand] -> unary name (decode operand)
  | `List [`String "binop"; `String name; left; right] ->
      binary name (decode left) (decode right)
  | _ -> failwith "invalid expression"

let error filename msg =
  Error (Spectec.Error.TaskParseError (Common.Location.Unknown, filename ^ ": " ^ msg))

let parse_string ~filename s =
  try Ok [decode (Yojson.Safe.from_string s)]
  with Yojson.Json_error msg | Failure msg -> error filename msg

let parse_file filename =
  try parse_string ~filename (In_channel.with_open_bin filename In_channel.input_all)
  with Sys_error msg -> error filename msg
