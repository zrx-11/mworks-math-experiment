using TySymbolicMath
@variables x
T = taylor_series(log(1 + x), x, ExpansionPoint=0, Order=6)
println(T)
