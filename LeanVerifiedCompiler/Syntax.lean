import LeanVerifiedCompiler.Source

namespace Syntax

declare_syntax_cat iexpr
syntax num : iexpr
syntax ident : iexpr
syntax:65 iexpr:65 " + " iexpr:66 : iexpr
syntax "(" iexpr ")" : iexpr
syntax "e{" iexpr "}" : term

macro_rules
  | `(e{ $v:num }) => `(Source.Expr.lit $v)
  | `(e{ $n:ident }) => `(Source.Expr.var $n)
  | `(e{ ($e:iexpr) }) => `(e{ $e })
  | `(e{ $e1:iexpr + $e2:iexpr }) => `(Source.Expr.add e{ $e1 } e{ $e2 })

end Syntax
