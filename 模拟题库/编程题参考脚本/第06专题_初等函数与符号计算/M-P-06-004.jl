using TySymbolicMath
@variables x
f = (x^3 - 8)/(x - 2)
println(limit(f, x, 2))
