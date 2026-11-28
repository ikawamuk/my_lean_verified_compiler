import LeanVerifiedCompiler.Common

namespace Source

abbrev Name := Nat

inductive Expr where
  | lit : Common.Val → Expr
  | var : Name → Expr
  | add : Expr → Expr → Expr
  deriving Repr

-- #eval Expr.add (.var 0) (.lit 1)

abbrev Env := Name → Common.Val

def evalExpr (e: Expr) (ρ: Env) : Common.Val :=
  match e with
  | .lit v => v
  | .var n => ρ n
  | .add e1 e2 => evalExpr e1 ρ + evalExpr e2 ρ

#eval evalExpr
  (.add (.var 0) (.lit 1))
  (fun x => if x == 0 then 43 else 0)

end Source
