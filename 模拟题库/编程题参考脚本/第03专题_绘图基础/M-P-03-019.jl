t = collect(range(0, 6*pi, length=600))
plot3(t .* cos.(t), t .* sin.(t), t, "b-")
title("conical spiral")
