# ============================================================
# 第 4 题  4 次 Bezier 曲线计算公式的矩阵形式
# ------------------------------------------------------------
# 4 次 Bezier 曲线：C(t) = Σ_{i=0}^{4} B_i^4(t) P_i ，t ∈ [0,1]
# 其中 B_i^4(t) = C(4,i) t^i (1-t)^(4-i)
# 把 5 个基函数按 t 的幂次展开：
#   B_0^4(t) = (1-t)^4      = 1 - 4t + 6t^2 -  4t^3 + t^4
#   B_1^4(t) = 4t(1-t)^3    =     4t - 12t^2 + 12t^3 - 4t^4
#   B_2^4(t) = 6t^2(1-t)^2  =           6t^2 - 12t^3 + 6t^4
#   B_3^4(t) = 4t^3(1-t)    =                  4t^3 - 4t^4
#   B_4^4(t) = t^4          =                          t^4
# 按 t 的幂次合并同类项即得矩阵形式：
#   C(t) = [1, t, t^2, t^3, t^4] · M · [P0; P1; P2; P3; P4]
#   M  =  [  1    0    0    0    0
#          -4    4    0    0    0
#           6  -12    6    0    0
#          -4   12  -12    4    0
#           1   -4    6   -4    1 ]
# 下面用程序按二项式展开生成 M，并做数值验证。
# ============================================================
using Printf

n = 4                                    # 曲线次数
# B_i^n(t) = C(n,i) t^i (1-t)^(n-i) = Σ_k m[k,i] t^k
# 二项式展开：m[k+1, i+1] = (-1)^(k-i) C(n,i) C(n-i, k-i)，k ≥ i
M = zeros(Int, n + 1, n + 1)
for i in 0:n
    for k in i:n
        M[k + 1, i + 1] = (-1)^(k - i) * binomial(n, i) * binomial(n - i, k - i)
    end
end

println("=== 第 4 题：4 次 Bezier 曲线计算公式的矩阵形式 ===")
println("C(t) = [1  t  t^2  t^3  t^4] · M · [P0; P1; P2; P3; P4]")
println("系数矩阵 M（第 k+1 行为 t^k 的系数，第 i+1 列为 P_i 的系数）：")
for k in 1:n+1
    println("   ", join([lpad(M[k, j], 3) for j in 1:n+1], " "))
end

# ---------------------- 数值验证 ----------------------
# 取第 5 题的 5 个控制顶点做检验
P = [0.8  0.0  0.5  1.0  0.2;
     1.0  0.99 0.5  0.01 1.0]            # 2×5，每列一个顶点

bernstein(n, i, t) = binomial(n, i) .* t .^ i .* (1 .- t) .^ (n - i)

t = collect(range(0.0, 1.0, length = 101))
# 形式一：Bernstein 基函数逐项求和
function bezier_bernstein(P, n, t)
    C = zeros(2, length(t))
    for i in 0:n
        C = C .+ P[:, i + 1] .* transpose(bernstein(n, i, t))
    end
    return C
end
C1 = bezier_bernstein(P, n, t)
# 形式二：矩阵形式  C = transpose(T * M * transpose(P))，T = [1, t, t^2, t^3, t^4]
T = [ones(length(t)) t t.^2 t.^3 t.^4]   # 101×5
C2 = transpose(T * M * transpose(P))      # 2×101

println()
println("数值验证（控制顶点取 P0=(0.8,1.0) P1=(0.0,0.99) P2=(0.5,0.5) P3=(1.0,0.01) P4=(0.2,1.0)）：")
println("  t     x(Bernstein)   y(Bernstein)     x(矩阵形式)    y(矩阵形式)")
for k in (1, 26, 51, 76, 101)
    @printf("  %.2f  %12.6f   %12.6f   %12.6f   %12.6f\n", t[k], C1[1, k], C1[2, k], C2[1, k], C2[2, k])
end
println("两种形式在 101 个采样点上的最大绝对偏差 = ", maximum(abs.(C1 .- C2)))
println("结论：按二项式展开得到的系数矩阵 M 正确，矩阵形式与 Bernstein 定义一致。")