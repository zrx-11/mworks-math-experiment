# ============================================================
# 第 5 题  4 次 Bezier 曲线（矩阵形式编程绘制）
# 控制顶点（共 5 个）：P0 = (0.8, 1.0)   P1 = (0.0, 0.99)
#                     P3 = (0.5, 0.5)   P5 = (1.0, 0.01)
#                     P6 = (0.2, 1.0)
# 第 4 题的矩阵形式：C(t) = [1, t, t^2, t^3, t^4] · M · [P0; P1; P3; P5; P6]
# ============================================================
using TyPlot
using PyCall
using Printf
const plt = pyimport("matplotlib.pyplot")

n = 4                                     # 4 次 Bezier 曲线
# 控制顶点：每列一个点，顺序 P0, P1, P3, P5, P6；第 1 行为 x，第 2 行为 y
P = [0.8  0.0  0.5  1.0  0.2;
     1.0  0.99 0.5  0.01 1.0]
names = ["P0", "P1", "P3", "P5", "P6"]

# 4 次 Bezier 曲线的系数矩阵
M = [ 1   0   0   0  0;
     -4   4   0   0  0;
      6 -12   6   0  0;
     -4  12 -12   4  0;
      1  -4   6  -4  1]

t = collect(range(0.0, 1.0, length = 201))
T = [ones(length(t)) t t.^2 t.^3 t.^4]    # 201×5，第 k 行为 [1, t, t^2, t^3, t^4]
C = transpose(T * M * transpose(P))       # 2×201，每一列为曲线上的点 C(t)

println("=== 第 5 题：4 次 Bezier 曲线（控制顶点 P0 P1 P3 P5 P6） ===")
println("控制顶点：P0 = (0.8, 1.0)   P1 = (0.0, 0.99)   P3 = (0.5, 0.5)")
println("          P5 = (1.0, 0.01)  P6 = (0.2, 1.0)")
println("曲线次数 n = $(n)，采样点数 = $(length(t))")
println("  t        x        y")
for k in (1, 51, 101, 151, 201)
    @printf("  %.2f  %8.4f %8.4f\n", t[k], C[1, k], C[2, k])
end
println("端点校验：C(0) = (", round(C[1, 1], digits = 4), ", ", round(C[2, 1], digits = 4), ") = P0")
println("          C(1) = (", round(C[1, end], digits = 4), ", ", round(C[2, end], digits = 4), ") = P6")

# 用 Bernstein 定义复核矩阵形式的计算结果
bernstein(n, i, t) = binomial(n, i) .* t .^ i .* (1 .- t) .^ (n - i)
function bezier_bernstein(P, n, t)
    C = zeros(2, length(t))
    for i in 0:n
        C = C .+ P[:, i + 1] .* transpose(bernstein(n, i, t))
    end
    return C
end
Cref = bezier_bernstein(P, n, t)
println("矩阵形式与 Bernstein 定义的最大偏差 = ", maximum(abs.(C .- Cref)))

# ---------------------------- 绘图 ----------------------------
figure();
plot(C[1, :], C[2, :], "b-", linewidth = 2.2);
hold("on");
plot(P[1, :], P[2, :], "k--", linewidth = 1.0);
plot(P[1, :], P[2, :], "ro", markersize = 6.0);
dx = [0.015, 0.02, -0.02, 0.02, 0.02];
dy = [0.035, 0.03, -0.07, 0.01, 0.035];
for i in 1:5
    text(P[1, i] + dx[i], P[2, i] + dy[i], names[i]);
end
xlabel("x"); ylabel("y");
title("Quartic Bezier curve (n = 4)");
legend(["Bezier curve", "Control polygon", "Control points"], loc = "lower left");
xlim([-0.08, 1.15]); ylim([-0.10, 1.10]);
grid("on");
fig = plt.gcf();
fig.set_facecolor("white");
fig.set_size_inches(7.2, 5.2);
outdir = joinpath(@__DIR__, "运行截图"); mkpath(outdir)
dst = joinpath(outdir, "结果5_4次Bezier曲线.png")
plt.savefig(dst, dpi = 160); plt.close("all")
println("已保存: 运行截图/" * basename(dst))