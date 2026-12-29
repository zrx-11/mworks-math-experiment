using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = (D^2)(y) == 6*x
cond1 = substitute(y, x, 0) == 0
cond2 = substitute(D(y), x, 0) == 1
println(dsolve(eqn, cond1, cond2))
