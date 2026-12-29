using TySymbolicMath
@variables x
f = cos(x)
println(int(f, x, 0, pi/2))
