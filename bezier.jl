using TyPlot

# 三个控制点（按题目坐标）：
# P0 = (0.0, 1.0), P1 = (0.4, 0.0), P2 = (1.0, 0.8)
P0 = [0.0, 1.0]
P1 = [0.4, 0.0]
P2 = [1.0, 0.8]

# 二次 Bezier 曲线：B(t) = (1-t)^2*P0 + 2(1-t)t*P1 + t^2*P2, 0 <= t <= 1
t = range(0.0, 1.0, length=201)
B = [(1 - s)^2 .* P0 .+ 2 * (1 - s) * s .* P1 .+ s^2 .* P2 for s in t]
bx = [p[1] for p in B]
by = [p[2] for p in B]

# 控制多边形 P0 -> P1 -> P2
px = [P0[1], P1[1], P2[1]]
py = [P0[2], P1[2], P2[2]]

figure(1)
plot(bx, by, "b-", linewidth=2)
hold("on")
plot(px, py, "r--", linewidth=1.5)
plot(px, py, "ro")
text(P0[1], P0[2], "  P0(0.0,1.0)")
text(P1[1], P1[2], "  P1(0.4,0.0)")
text(P2[1], P2[2], "  P2(1.0,0.8)")
hold("off")
legend(["二次Bezier曲线", "控制多边形", "控制点"])
title("二次Bezier曲线")
xlabel("x")
ylabel("y")
grid("on")
axis("equal")

outfile = joinpath(@__DIR__, "bezier.png")
saveas(gcf(), outfile)
println("图像已保存到: ", outfile)
