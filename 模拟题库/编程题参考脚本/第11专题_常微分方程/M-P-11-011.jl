using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = D(y) == x + y
cond1 = substitute(y, x, 0) == 1
println(dsolve(eqn, cond1))
