using TyPlot

# 第十二次作业 第2题
# Sierpinski 地毯：初始矩形 S0=[0,1]×[0,1]，每条边三等分，
# 去掉中心 1/9，对其余 8 个黑色矩形递归同样操作，绘制到 S5。

function carpet!(rects, x0, y0, w, h, depth)
    if depth == 0
        push!(rects, (x0, y0, w, h))
        return
    end
    w3 = w / 3
    h3 = h / 3
    for i in 0:2, j in 0:2
        if !(i == 1 && j == 1)
            carpet!(rects, x0 + i*w3, y0 + j*h3, w3, h3, depth - 1)
        end
    end
end

rects = Tuple{Float64,Float64,Float64,Float64}[]
carpet!(rects, 0.0, 0.0, 1.0, 1.0, 5)

m = length(rects)
X = zeros(4, m)
Y = zeros(4, m)
for k in 1:m
    x0, y0, w, h = rects[k]
    X[:, k] = [x0, x0+w, x0+w, x0]
    Y[:, k] = [y0, y0, y0+h, y0+h]
end

figure();
plt_fill(X, Y, "k");
axis("square");
title("Sierpinski 地毯 S5");
