using TySymbolicMath
@variables n

# 第2题：Σ(n=1→∞) n³/3ⁿ
R2 = symsum(n^3/3^n, n, 1, Inf)
println(R2)
