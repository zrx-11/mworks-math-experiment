t = collect(range(0, 2*pi, length=300))
plot(cos.(t), sin.(t), "b-")
axis("equal")
title("unit circle")
