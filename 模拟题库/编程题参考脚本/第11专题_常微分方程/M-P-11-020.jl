using TySymbolicMath
@variables t x(t) y(t)
D = Differential(t)
eqn = [D(x) == y, D(y) == -x]
cond = [substitute(x, t, 0) == 1, substitute(y, t, 0) == 0]
println(dsolve(eqn, cond))
