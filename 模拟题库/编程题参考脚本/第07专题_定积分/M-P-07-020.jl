using TySymbolicMath
@variables x t
F = int(1/t, t, 1, x)
println(F)
println(substitute(F, x, exp(1)))
