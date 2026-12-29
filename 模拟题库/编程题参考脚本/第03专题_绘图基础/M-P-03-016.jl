x = collect(range(-3, 3, length=70)); y = collect(range(-3, 3, length=70))
X, Y = meshgrid2(x, y)
mesh(X, Y, X.^2 .- Y.^2)
title("hyperbolic paraboloid")
