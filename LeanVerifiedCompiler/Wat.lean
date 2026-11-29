import LeanVerifiedCompiler.Wasm

namespace Wat

def indent (depth : Nat) : String :=
  String.ofList (List.replicate (depth * 2) ' ')

def binOpToWat (op : Common.BinOp) : String :=
  match op with
  | .add => "i32.add"
  | .sub => "i32.sub"
  | .mul => "i32.mul"
  | .shrS => "i32.shr_s"
  | .ltS => "i32.lt_s"

def instrToWat (c : Wasm.Instr) (depth : Nat) : String :=
  let pad := indent depth
  match c with
  | .i32Const v => pad ++ "i32.const " ++ toString v.toNat
  | .localGet i => pad ++ "local.get " ++ toString i
  | .localSet i => pad ++ "local.set " ++ toString i
  | .i32BinOp op => pad ++ binOpToWat op
  | .ifElse ts fs =>
    pad ++ "if\n" ++
    String.intercalate "\n" (ts.map (fun i => instrToWat i (depth + 1))) ++ "\n" ++
    pad ++ "else\n" ++
    String.intercalate "\n" (fs.map (fun i => instrToWat i (depth + 1))) ++ "\n" ++
    pad ++ "end"
  | .loop bs =>
    pad ++ "loop\n" ++
    String.intercalate "\n" (bs.map (fun i => instrToWat i (depth + 1))) ++ "\n" ++
    pad ++ "end"
  | .br d => pad ++ "br " ++ toString d
  | .label _ _ _ => "unreachable"

def moduleToWat (n :Nat) (cs : List Wasm.Instr) : String :=
  "(module\n" ++
  "  (func (export \"main\")\n" ++
  "    (param " ++ String.intercalate " " (List.replicate n "i32") ++ ")\n" ++
  "    (result i32)" ++ "\n" ++
  String.intercalate "\n" (cs.map (fun i => instrToWat i 2)) ++ "\n" ++
  "    local.get 0\n" ++
  "  )\n" ++
  ")\n"

end Wat
