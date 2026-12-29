using TySymbolicMath
@variables x
T = taylor_series(sin(x), x, ExpansionPoint=pi/2, Order=5)
println(T)
