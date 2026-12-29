using TyImageProcessing
G = UInt8[0 0 1; 1 2 2]
h = imhist(G)
println(h[1:5])
println(sum(h))
