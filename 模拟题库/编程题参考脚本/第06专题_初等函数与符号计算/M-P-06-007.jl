using TySymbolicMath
@variables x
f = (2*x^2 + 1)/(x^2 + 3)
println(limit(f, x, Inf))
