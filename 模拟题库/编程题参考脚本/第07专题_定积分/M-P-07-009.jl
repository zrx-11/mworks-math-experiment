using TySymbolicMath
@variables x
f = x*exp(x)
println(int(f, x, 0, 1))
