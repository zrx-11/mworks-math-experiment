using TySymbolicMath
@variables x
f = atan(x)/x
println(limit(f, x, 0))
