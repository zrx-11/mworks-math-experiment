using TyImageProcessing, TyPlot, Statistics
G = zeros(20, 20)
G[:, 11:20] .= 1.0
E1 = imedge(G, "Sobel")
E2 = imedge(G, "Sobel"; direction="both")
println(E1 == E2)
