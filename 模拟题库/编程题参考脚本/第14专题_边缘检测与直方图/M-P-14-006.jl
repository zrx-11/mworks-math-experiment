using TyImageProcessing, TyPlot, Statistics
G = zeros(20, 20)
G[:, 11:20] .= 1.0
Eh = imedge(G, "Sobel"; direction="horizontal")
Ev = imedge(G, "Sobel"; direction="vertical")
println(count(!iszero, Eh), " ", count(!iszero, Ev))
figure()
subplot(1,2,1); imshow(Eh); title("horizontal")
subplot(1,2,2); imshow(Ev); title("vertical")
