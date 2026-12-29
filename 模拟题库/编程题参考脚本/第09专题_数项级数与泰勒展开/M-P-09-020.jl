using TySymbolicMath
@variables x
T = taylor_series(cos(x), x, ExpansionPoint=pi/3, Order=4)
println(T)
