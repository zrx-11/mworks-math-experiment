using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = (1 + x^2)*(D^2)(y) == 2*x*D(y)
cond1 = substitute(y, x, 0) == 1
cond2 = substitute(D(y), x, 0) == 3
println(dsolve(eqn, cond1, cond2))
