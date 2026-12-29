using TyPlot
x = collect(range(-2, 2, length=60))
y = collect(range(-2, 2, length=60))
X, Y = meshgrid2(x, y)
Z = .-(X.^2 .+ Y.^2)
figure()
surf(X, Y, Z);
title("downward elliptic paraboloid")
