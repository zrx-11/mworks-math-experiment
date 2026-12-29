t = collect(range(0, 2*pi, length=300))
plot(3 .* cos.(t), 2 .* sin.(t), "b-")
axis("equal")
title("ellipse")
