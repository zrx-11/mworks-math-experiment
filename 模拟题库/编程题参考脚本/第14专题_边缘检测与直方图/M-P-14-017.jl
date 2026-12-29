using TyImageProcessing, TyPlot, Statistics
G = zeros(20, 20)
G[:, 11:20] .= 1.0
G2 = G .+ 0.05 .* rand(20, 20)
E1 = imedge(G, "Sobel")
E2 = imedge(G2, "Sobel")
println(count(!iszero, E1), " ", count(!iszero, E2))
