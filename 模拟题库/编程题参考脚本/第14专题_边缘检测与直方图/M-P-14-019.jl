using TyImageProcessing, TyPlot, Statistics
G = zeros(20, 20)
G[:, 11:20] .= 1.0
E = imedge(G, "Sobel")
println(size(E))
println(size(E) == size(G))
