using TySymbolicMath
@variables x
f = exp(x)
println(int(f, x, 0, 1))
