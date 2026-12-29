using TySymbolicMath
@variables x t
F = int(t^2, t, 0, x)
println(F)
println(substitute(F, x, 2))
