using TyPlot

# 四个控制点（按题目坐标）：
# P0 = (0.0, 1.0), P1 = (0.4, 0.0), P2 = (0.7, 0.5), P3 = (1.0, 0.9)
P0 = [0.0, 1.0]
P1 = [0.4, 0.0]
P2 = [0.7, 0.5]
P3 = [1.0, 0.9]

# 三次 Bezier 曲线：
# B(t) = (1-t)^3*P0 + 3(1-t)^2*t*P1 + 3(1-t)*t^2*P2 + t^3*P3, 0 <= t <= 1
t = range(0.0, 1.0, length=301)
B = [(1 - s)^3 .* P0 .+ 3 * (1 - s)^2 * s .* P1 .+ 3 * (1 - s) * s^2 .* P2 .+ s^3 .* P3 for s in t]
bx = [p[1] for p in B]
by = [p[2] for p in B]

# 控制多边形 P0 -> P1 -> P2 -> P3
px = [P0[1], P1[1], P2[1], P3[1]]
py = [P0[2], P1[2], P2[2], P3[2]]

figure(2)
plot(bx, by, "b-", linewidth=2)
hold("on")
plot(px, py, "r--", linewidth=1.5)
plot(px, py, "ro")
text(P0[1], P0[2], "  P0(0.0,1.0)")
text(P1[1], P1[2], "  P1(0.4,0.0)")
text(P2[1], P2[2], "  P2(0.7,0.5)")
text(P3[1], P3[2], "  P3(1.0,0.9)")
hold("off")
legend(["三次Bezier曲线", "控制多边形", "控制点"])
title("三次Bezier曲线")
xlabel("x")
ylabel("y")
grid("on")
axis("equal")

outfile = joinpath(@__DIR__, "bezier3.png")
saveas(gcf(), outfile)
println("图像已保存到: ", outfile)
