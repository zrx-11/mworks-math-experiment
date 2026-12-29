using TySymbolicMath
@variables x
T = taylor_series(sin(x), x, ExpansionPoint=0, Order=8)
println(T)
