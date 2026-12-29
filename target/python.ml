module Target : Spectec.Target.S = struct
  let name = "python"
  let spec_dir = "spec"
  let builtins = []
  let opaque_types = []
  let with_state f = f ()
  let is_impure_func _ = false
  let is_impure_rel _ = false
  let state_version = ref 0
end

module Eval : Spectec.Task.S with type input = string = struct
  module Target = Target
  type input = string

  let name = "eval"
  let source filename = filename
  let expectation _ = Spectec.Task.Positive
  let collect ?dir:_ () = []

  let parse_string = Parse.parse_string
  let parse_input = Parse.parse_file
  let unparse = Unparse.unparse
  let format_output = Unparse.format_output
  let save_output _ _ = ()

  let run _ ~values ~eval_rel ~eval_func:_ = eval_rel "Eval_expr" values
end

module Eval_cli : Cli.Task_cli.S = struct
  module Task = Eval
  let flags =
    let open Core.Command.Param in
    flag "-p" (required string) ~doc:"FILE JSON AST"
end

module Cli : Cli.Target_cli.S = struct
  module Target = Target
  let command =
    Core.Command.group ~summary:"Python expressions"
      [Cli.Subcommand.make_task (module Target) ~name:"eval"
         ~summary:"Evaluate an expression" (module Eval_cli)]
end
