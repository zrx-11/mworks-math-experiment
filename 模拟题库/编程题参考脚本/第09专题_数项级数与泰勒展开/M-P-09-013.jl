using TySymbolicMath
@variables x
T = taylor_series(exp(x), x, ExpansionPoint=0, Order=6)
println(T)
