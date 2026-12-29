using TySymbolicMath
@variables x
f = (1 + 1/x)^x
println(limit(f, x, Inf))
