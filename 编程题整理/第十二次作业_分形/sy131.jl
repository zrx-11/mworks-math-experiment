using TyPlot

# 第十二次作业 第1题
# 以 a=(0,0), b=(2,0), c=(1,sqrt(3)) 为顶点，
# 线段 ab、bc、ca 分别生成 Koch 曲线，同一窗口绘制，递归 5 次。

function koch(p1, p2, depth)
    if depth == 0
        return [p1, p2]
    end
    x1, y1 = p1
    x2, y2 = p2
    dx = (x2 - x1) / 3
    dy = (y2 - y1) / 3
    pa = (x1 + dx, y1 + dy)
    pb = (x1 + 2*dx, y1 + 2*dy)
    # 中间段向量旋转 60°，得到凸起顶点
    ang = pi / 3
    rx = cos(ang)*dx - sin(ang)*dy
    ry = sin(ang)*dx + cos(ang)*dy
    pc = (pb[1] + rx, pb[2] + ry)
    v1 = koch(p1, pa, depth - 1)
    v2 = koch(pa, pc, depth - 1)
    v3 = koch(pc, pb, depth - 1)
    v4 = koch(pb, p2, depth - 1)
    return [v1; v2[2:end]; v3[2:end]; v4[2:end]]
end

a = (0.0, 0.0)
b = (2.0, 0.0)
c = (1.0, sqrt(3.0))

pab = koch(a, b, 5)
pbc = koch(b, c, 5)
pca = koch(c, a, 5)
pts = [pab; pbc[2:end]; pca[2:end]]

xs = [p[1] for p in pts]
ys = [p[2] for p in pts]

figure();
plot(xs, ys, "b-");
axis("square");
title("Koch 曲线（递归 5 次）");
