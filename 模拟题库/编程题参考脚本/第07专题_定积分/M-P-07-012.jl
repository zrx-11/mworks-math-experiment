using TySymbolicMath
@variables x
f = x/(1 + x^2)
println(int(f, x, 0, 1))
