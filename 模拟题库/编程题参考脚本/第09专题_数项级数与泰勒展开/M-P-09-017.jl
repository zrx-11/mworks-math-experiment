using TySymbolicMath
@variables x
T = taylor_series(1/(1 - x), x, ExpansionPoint=0, Order=5)
println(T)
