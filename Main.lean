import LeanVerifiedCompiler

def main : IO Unit := do
  let prog := Source.logicalNot
  let wat := Wat.moduleToWat
    (Compile.maxVarStmt prog + 1)
    (Compile.compileStmt prog)
  IO.FS.createDirAll "out"
  IO.FS.writeFile "out/not.wat" wat
