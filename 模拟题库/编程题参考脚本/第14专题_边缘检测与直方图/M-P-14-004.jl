using TyImageProcessing, TyPlot
G = zeros(20,20); G[:,11:20] .= 1.0
G = G .+ 0.05 .* rand(20,20)
E = imedge(G, "Canny"; thresh=[0.1,0.25])
println(count(!iszero, E))
figure()
imshow(E); title("Canny")
