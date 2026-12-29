using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = (D^2)(y) - 3*D(y) + 2*y == 0
cond1 = substitute(y, x, 0) == 1
cond2 = substitute(D(y), x, 0) == 2
println(dsolve(eqn, cond1, cond2))
