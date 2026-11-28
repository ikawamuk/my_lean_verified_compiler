import LeanVerifiedCompiler.Common

abbrev LocalIdx := Nat

inductive Instr where
  | i32Const : Common.Val → Instr
  | localGet : LocalIdx → Instr
  | localset : LocalIdx → Instr
  | i32Add : Instr
  deriving Repr

abbrev Locals := LocalIdx → Common.Val
abbrev Stack := List Common.Val

structure Config where
  cont : List Instr
  locals : Locals
  stack : Stack
