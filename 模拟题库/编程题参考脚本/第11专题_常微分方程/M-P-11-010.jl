using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = D(y) == 1 + y^2
cond1 = substitute(y, x, 0) == 0
println(dsolve(eqn, cond1))
