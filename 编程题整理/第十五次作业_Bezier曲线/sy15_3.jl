# ============================================================
# 第 3 题  二段 3 次 Bezier 曲线
# 7 个顶点：P0 = (0.8, 1.0)   P1 = (0.0, 0.99)  P2 = (0.0, 0.55)
#           P3 = (0.5, 0.5)   P4 = (1.0, 0.45)  P5 = (1.0, 0.01)
#           P6 = (0.2, 1.0)
# 第一段：以 P0 P1 P2 P3 为控制顶点；第二段：以 P3 P4 P5 P6 为控制顶点
# ============================================================
using TyPlot
using PyCall
using Printf
const plt = pyimport("matplotlib.pyplot")

# 7 个顶点：每列一个点（第 i 列为 P_{i-1}）
P = [0.8  0.0  0.0  0.5  1.0  1.0  0.2;
     1.0  0.99 0.55 0.5  0.45 0.01 1.0]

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
C1 = bezier(P[:, 1:4], t)                # 第一段：P0 P1 P2 P3
C2 = bezier(P[:, 4:7], t)                # 第二段：P3 P4 P5 P6

println("=== 第 3 题：二段 3 次 Bezier 曲线 ===")
println("第一段控制顶点：P0=(0.8, 1.0)  P1=(0.0, 0.99)  P2=(0.0, 0.55)  P3=(0.5, 0.5)")
println("第二段控制顶点：P3=(0.5, 0.5)  P4=(1.0, 0.45)  P5=(1.0, 0.01)  P6=(0.2, 1.0)")
println("每段次数 n = 3，每段采样点数 = $(length(t))")
println()
println("第一段 (P0 P1 P2 P3)：")
println("  t        x        y")
for k in (1, 51, 101, 151, 201)
    @printf("  %.2f  %8.4f %8.4f\n", t[k], C1[1, k], C1[2, k])
end
println("第二段 (P3 P4 P5 P6)：")
println("  t        x        y")
for k in (1, 51, 101, 151, 201)
    @printf("  %.2f  %8.4f %8.4f\n", t[k], C2[1, k], C2[2, k])
end

# 连接点 P3 处的连续性：第一段末端切向量与第二段始端切向量
T1 = 3 .* (P[:, 4] .- P[:, 3])           # C1'(1) = 3(P3 - P2)
T2 = 3 .* (P[:, 5] .- P[:, 4])           # C2'(0) = 3(P4 - P3)
println()
@printf("连接点：第一段终点 C1(1) = (%.4f, %.4f)，第二段起点 C2(0) = (%.4f, %.4f)，重合于 P3\n",
        C1[1, end], C1[2, end], C2[1, 1], C2[2, 1])
@printf("第一段末端切向量：3(P3-P2) = (%.2f, %.2f)\n", T1[1], T1[2])
@printf("第二段始端切向量：3(P4-P3) = (%.2f, %.2f)\n", T2[1], T2[2])
dT = maximum(abs.(T1 .- T2))
@printf("两切向量最大分量差 = %.2e（浮点舍入误差量级）\n", dT)
if dT < 1e-12
    println("结论：C1'(1) = C2'(0)，P3 处一阶导数连续，两段曲线 C1 光滑连接。")
end

# ---------------------------- 绘图 ----------------------------
figure();
plot(C1[1, :], C1[2, :], "b-", linewidth = 2.2);
hold("on");
plot(C2[1, :], C2[2, :], "r-", linewidth = 2.2);
plot(P[1, :], P[2, :], "k--", linewidth = 1.0);
plot(P[1, :], P[2, :], "ko", markersize = 4.5);
plot(P[1, 4], P[2, 4], "go", markersize = 8.0, linewidth = 2.0);   # 连接点 P3
dx = [-0.03, 0.02, 0.02, -0.075, 0.02, 0.02, 0.02];
dy = [ 0.04, 0.035, -0.065, -0.075, 0.02, 0.02, 0.035];
for i in 1:7
    text(P[1, i] + dx[i], P[2, i] + dy[i], "P$(i-1)");
end
xlabel("x"); ylabel("y");
title("Two cubic Bezier segments joined at P3");
legend(["Segment 1: P0 P1 P2 P3", "Segment 2: P3 P4 P5 P6", "Control polygon", "Control points", "Join point P3"],
       loc = "lower left");
xlim([-0.08, 1.16]); ylim([-0.08, 1.12]);
grid("on");
fig = plt.gcf();
fig.set_facecolor("white");
fig.set_size_inches(7.4, 5.4);
plt.gca().set_aspect("equal", adjustable = "box");
outdir = joinpath(@__DIR__, "运行截图"); mkpath(outdir)
dst = joinpath(outdir, "结果3_两段3次Bezier曲线.png")
plt.savefig(dst, dpi = 160); plt.close("all")
println("已保存: 运行截图/" * basename(dst))