using TySymbolicMath
@variables x y(x)
D = Differential(x)
eqn = (D^4)(y) - 2*(D^3)(y) + (D^2)(y) == 0
println(dsolve(eqn))
