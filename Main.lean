import LeanVerifiedCompiler

def main : IO Unit := do
  let prog := Source.mul
  let wat := Wat.moduleToWat
    (Compile.maxVarStmt prog + 1)
    (Compile.compileStmt prog)
  IO.FS.createDirAll "out"
  IO.FS.writeFile "out/mul.wat" wat
