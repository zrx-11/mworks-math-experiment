using TySymbolicMath
@variables x
f = cos(x)
println(int(f, x, -pi, pi))
