using TySymbolicMath
@variables x
f = sin(x)^2
println(int(f, x, 0, pi))
