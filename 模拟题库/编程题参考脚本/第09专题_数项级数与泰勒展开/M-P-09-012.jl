using TySymbolicMath
@variables n
println(symsum((n + 1)/(n*2^n), n, 1, Inf))
