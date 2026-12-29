using TySymbolicMath
@variables x
f = (x^2 - 1)/(x - 1)
println(limit(f, x, 1))
