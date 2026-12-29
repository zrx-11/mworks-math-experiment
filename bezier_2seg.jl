using TyPlot

# 7 个控制顶点（按题目坐标）：
# P0=(0.8,1.0), P1=(0.0,0.99), P2=(0.0,0.55), P3=(0.5,0.5),
# P4=(1.0,0.45), P5=(1.0,0.01), P6=(0.2,1.0)
P = [[0.8, 1.0], [0.0, 0.99], [0.0, 0.55], [0.5, 0.5],
     [1.0, 0.45], [1.0, 0.01], [0.2, 1.0]]

# 三次 Bezier 曲线：B(t) = (1-t)^3 P0 + 3(1-t)^2 t P1 + 3(1-t) t^2 P2 + t^3 P3
function cubic_bezier(Q0, Q1, Q2, Q3; n=301)
    t = range(0.0, 1.0, length=n)
    return [(1 - s)^3 .* Q0 .+ 3 * (1 - s)^2 * s .* Q1 .+ 3 * (1 - s) * s^2 .* Q2 .+ s^3 .* Q3 for s in t]
end

# 第一段：P0 P1 P2 P3；第二段：P3 P4 P5 P6（共享连接点 P3）
seg1 = cubic_bezier(P[1], P[2], P[3], P[4])
seg2 = cubic_bezier(P[4], P[5], P[6], P[7])

bx1 = [p[1] for p in seg1]; by1 = [p[2] for p in seg1]
bx2 = [p[1] for p in seg2]; by2 = [p[2] for p in seg2]

# 两段控制多边形
poly1x = [P[1][1], P[2][1], P[3][1], P[4][1]]
poly1y = [P[1][2], P[2][2], P[3][2], P[4][2]]
poly2x = [P[4][1], P[5][1], P[6][1], P[7][1]]
poly2y = [P[4][2], P[5][2], P[6][2], P[7][2]]
allx = [p[1] for p in P]
ally = [p[2] for p in P]

figure(3)
plot(bx1, by1, "b-", linewidth=2)
hold("on")
plot(bx2, by2, "g-", linewidth=2)
plot(poly1x, poly1y, "r--", linewidth=1.2)
plot(poly2x, poly2y, "m--", linewidth=1.2)
plot(allx, ally, "ko")
for i in 1:7
    text(P[i][1], P[i][2], "  P$(i-1)($(P[i][1]),$(P[i][2]))")
end
hold("off")
legend(["第一段Bezier曲线(P0-P3)", "第二段Bezier曲线(P3-P6)",
        "第一段控制多边形", "第二段控制多边形", "控制点"])
title("两段三次Bezier曲线")
xlabel("x")
ylabel("y")
grid("on")
axis("equal")

outfile = joinpath(@__DIR__, "bezier_2seg.png")
saveas(gcf(), outfile)
println("图像已保存到: ", outfile)
