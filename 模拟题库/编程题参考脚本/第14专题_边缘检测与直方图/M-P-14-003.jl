using TyImageProcessing, TyPlot, Statistics
G = zeros(20, 20)
G[:, 11:20] .= 1.0
E = imedge(G, "Roberts")
println(count(!iszero, E))
figure()
imshow(E); title("Roberts")
