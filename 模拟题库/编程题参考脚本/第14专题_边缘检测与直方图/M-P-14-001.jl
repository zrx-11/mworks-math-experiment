using TyImageProcessing, TyPlot, Statistics
G = zeros(20, 20)
G[:, 11:20] .= 1.0
E = imedge(G, "Sobel")
println(size(E))
println(count(!iszero, E))
figure()
subplot(1,2,1); imshow(G); title("原图")
subplot(1,2,2); imshow(E); title("Sobel")
