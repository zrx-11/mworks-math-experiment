using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = D(y) == 2*y
cond1 = substitute(y, x, 0) == 3
println(dsolve(eqn, cond1))
