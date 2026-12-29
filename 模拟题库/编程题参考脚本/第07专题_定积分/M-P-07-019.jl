using TySymbolicMath
@variables x t
F = int(sin(t), t, 0, x)
println(F)
println(substitute(F, x, pi/2))
