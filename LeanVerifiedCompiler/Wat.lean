import LeanVerifiedCompiler.Wasm

namespace Wat

def instrToWat (c : Wasm.Instr) : String :=
  match c with
  | .i32Const v => "i32.const " ++ toString v.toNat
  | .localGet i => "local.get " ++ toString i
  | .localSet i => "local.set " ++ toString i
  | .i32Add => "i32.add"
  | .ifElse ts fs =>
      "if " ++ String.intercalate " " (ts.map instrToWat) ++
      " else " ++ String.intercalate " " (fs.map instrToWat) ++ " end"
  | .label _ => "unreachable"

def moduleToWat (n :Nat) (cs : List Wasm.Instr) : String :=
  "(module\n" ++
  "  (func (export \"main\")\n" ++
  "    (param " ++ String.intercalate " " (List.replicate n "i32") ++ ")\n" ++
  "    (result i32)" ++ "\n" ++
  "    " ++ String.intercalate "\n    " (cs.map instrToWat) ++ "\n" ++
  "    local.get 0\n" ++
  "  )\n" ++
  ")\n"

end Wat
