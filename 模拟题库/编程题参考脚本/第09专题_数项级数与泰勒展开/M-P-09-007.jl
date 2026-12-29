using TySymbolicMath
@variables n
println(symsum(n^2/2^n, n, 1, Inf))
