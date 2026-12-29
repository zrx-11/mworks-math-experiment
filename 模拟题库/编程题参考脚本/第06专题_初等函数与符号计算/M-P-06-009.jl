using TySymbolicMath
@variables x
f = x*log(1 + x)/sin(x^2)
println(limit(f, x, 0))
