using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = (D^2)(y) + 4*y == 0
cond1 = substitute(y, x, 0) == 2
cond2 = substitute(D(y), x, 0) == 0
println(dsolve(eqn, cond1, cond2))
