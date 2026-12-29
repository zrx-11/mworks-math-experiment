using TySymbolicMath
@variables n
println(symsum((-1)^(n + 1)/n, n, 1, Inf))
