using TySymbolicMath
@variables x
f = (1 - cos(x))/x^2
println(limit(f, x, 0))
