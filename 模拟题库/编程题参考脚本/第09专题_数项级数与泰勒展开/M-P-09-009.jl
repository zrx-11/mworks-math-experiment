using TySymbolicMath
@variables n
println(symsum((-1)^n/(2*n + 1), n, 0, Inf))
