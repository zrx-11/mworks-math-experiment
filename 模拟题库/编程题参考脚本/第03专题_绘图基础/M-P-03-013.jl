x = collect(range(-2, 2, length=301))
y = [v < 0 ? v : v^2 for v in x]
plot(x, y, "b-")
title("piecewise")
