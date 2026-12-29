using TySymbolicMath
@variables x
f = 1/(1 - x) - 1/(1 - x^3)
println(limit(f, x, 1))
