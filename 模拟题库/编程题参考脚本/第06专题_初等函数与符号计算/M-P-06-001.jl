using TySymbolicMath
@variables x
f = sin(x)/x
println(limit(f, x, 0))
