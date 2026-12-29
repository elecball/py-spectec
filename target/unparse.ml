open Lang.Il

let unparse ~spec:_ vs =
  String.concat ", " (List.map Print.string_of_value vs)

let format_output = function
  | [v] -> (
      match Value.flatten_case_v v with
      | _, ["_INT"], [n] -> Bigint.to_string (Lang.Xl.Num.to_int (Value.get_num n))
      | _, ["_Bool"], [b] -> if Value.get_bool b then "True" else "False"
      | _ -> failwith "expected _INT or _Bool")
  | _ -> failwith "expected one value"
