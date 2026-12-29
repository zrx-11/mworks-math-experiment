using TySymbolicMath
@variables x
f = (sqrt(x + 1) - 1)/x
println(limit(f, x, 0))
