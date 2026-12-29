t = collect(range(0, 4*pi, length=400))
figure()
plot3(cos.(t), sin.(t), t, "b-")
title("helix")
