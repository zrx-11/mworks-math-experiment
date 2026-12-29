using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = D(y) + 3*y == 8
cond1 = substitute(y, x, 0) == 2
println(dsolve(eqn, cond1))
