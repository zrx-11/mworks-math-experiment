# ============================================================
# 第 1 题  2 次 Bezier 曲线
# 控制顶点：P0 = (0.0, 1.0)   P1 = (0.4, 0.0)   P2 = (1.0, 0.8)
# 曲线方程：C(t) = (1-t)^2 P0 + 2t(1-t) P1 + t^2 P2,  t ∈ [0, 1]
# ============================================================
using TyPlot
using PyCall
using Printf
const plt = pyimport("matplotlib.pyplot")

# 控制顶点：每列一个点（第 i 列为 P_{i-1}），第 1 行为 x，第 2 行为 y
P = [0.0  0.4  1.0;
     1.0  0.0  0.8]
n = size(P, 2) - 1                       # Bezier 曲线次数 n = 2

# Bernstein 基函数 B_{i,n}(t) = C(n,i) * t^i * (1-t)^(n-i)
bernstein(n, i, t) = binomial(n, i) .* t .^ i .* (1 .- t) .^ (n - i)

# 按定义 C(t) = Σ P_i * B_{i,n}(t) 计算整条曲线，返回 2×N 矩阵
function bezier(P, t)
    n = size(P, 2) - 1
    C = zeros(2, length(t))
    for i in 0:n
        C = C .+ P[:, i + 1] .* transpose(bernstein(n, i, t))
    end
    return C
end

t = collect(range(0.0, 1.0, length = 201))
C = bezier(P, t)

println("=== 第 1 题：以 P0 P1 P2 为顶点的 2 次 Bezier 曲线 ===")
println("控制顶点：P0 = (0.0, 1.0)   P1 = (0.4, 0.0)   P2 = (1.0, 0.8)")
println("曲线次数 n = $(n)，采样点数 = $(length(t))")
println("  t        x        y")
for k in (1, 51, 101, 151, 201)
    @printf("  %.2f  %8.4f %8.4f\n", t[k], C[1, k], C[2, k])
end
println("端点校验：C(0) = (", C[1, 1], ", ", C[2, 1], ") = P0")
println("          C(1) = (", C[1, end], ", ", C[2, end], ") = P2")

# ---------------------------- 绘图 ----------------------------
figure();
plot(C[1, :], C[2, :], "b-", linewidth = 2.2);
hold("on");
plot(P[1, :], P[2, :], "k--", linewidth = 1.0);
plot(P[1, :], P[2, :], "ro", markersize = 6.0);
text(P[1, 1] - 0.02, P[2, 1] + 0.035, "P0");
text(P[1, 2] - 0.02, P[2, 2] - 0.06, "P1");
text(P[1, 3] - 0.04, P[2, 3] + 0.035, "P2");
xlabel("x"); ylabel("y");
title("Quadratic Bezier curve (n = 2)");
legend(["Bezier curve", "Control polygon", "Control points"], loc = "upper right");
xlim([-0.06, 1.06]); ylim([-0.10, 1.08]);
grid("on");
fig = plt.gcf();
fig.set_facecolor("white");
fig.set_size_inches(7.2, 5.0);
outdir = joinpath(@__DIR__, "运行截图"); mkpath(outdir)
dst = joinpath(outdir, "结果1_2次Bezier曲线.png")
plt.savefig(dst, dpi = 160); plt.close("all")
println("已保存: 运行截图/" * basename(dst))