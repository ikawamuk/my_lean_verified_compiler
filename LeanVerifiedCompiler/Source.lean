import LeanVerifiedCompiler.Common

abbrev Name := Nat
inductive Expr where
  | lit : Common.Val → Expr
  | var : Name → Expr
  | add : Expr → Expr → Expr
  deriving Repr

#eval Expr.add (.var 0) (.lit 1)
