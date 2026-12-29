using TyImageProcessing
G = fill(100.0, 20, 20); G[:,11:20] .= 110.0
H = histeq(G)
E1 = imedge(G, "Sobel")
E2 = imedge(H, "Sobel")
println(count(!iszero, E1), " ", count(!iszero, E2))
