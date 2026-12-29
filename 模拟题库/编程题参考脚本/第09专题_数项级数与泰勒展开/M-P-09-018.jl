using TySymbolicMath
@variables x
T = taylor_series(exp(x), x, ExpansionPoint=1, Order=4)
println(T)
