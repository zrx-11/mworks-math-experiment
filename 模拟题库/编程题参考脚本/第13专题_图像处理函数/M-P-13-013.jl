using TyImageProcessing
R = fill(0.2, 4, 4); G = fill(0.5, 4, 4); B = fill(0.8, 4, 4)
A = cat(R, G, B; dims=3)
G1 = rgb2gray(A)
println(size(A))
println(size(G1))
