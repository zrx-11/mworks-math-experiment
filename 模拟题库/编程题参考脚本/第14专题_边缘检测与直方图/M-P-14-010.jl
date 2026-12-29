using TyImageProcessing, Statistics
G = UInt8[10 10 20 20; 10 20 20 30; 20 20 30 30; 20 30 30 30]
H = histeq(G)
println(minimum(G), " ", maximum(G))
println(minimum(H), " ", maximum(H))
