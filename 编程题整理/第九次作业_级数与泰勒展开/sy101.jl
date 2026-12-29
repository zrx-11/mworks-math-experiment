using TySymbolicMath
@variables n

# 第1题：Σ(n=1→∞) (n+1)/(n·2ⁿ)
R1 = symsum((n+1)/(n*2^n), n, 1, Inf)
println(R1)
