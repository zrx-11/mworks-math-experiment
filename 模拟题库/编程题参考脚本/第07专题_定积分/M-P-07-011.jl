using TySymbolicMath
@variables x
f = 1/(1 + x^2)
println(int(f, x, 0, 1))
