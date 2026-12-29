using TyImageProcessing
G = rand(UInt8, 20, 30)
h = imhist(G)
println(sum(h))
println(sum(h) == 600)
