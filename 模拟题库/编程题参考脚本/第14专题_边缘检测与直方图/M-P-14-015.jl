using TyImageProcessing
R = zeros(20,20); R[:,11:20] .= 1.0
A = cat(R, R, R; dims=3)
G = rgb2gray(A)
E = imedge(G, "Sobel")
println(size(G))
println(count(!iszero, E))
