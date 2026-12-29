using TyImageProcessing
c1 = UInt8[10 10 20 20; 10 20 20 30; 20 20 30 30; 20 30 30 30]
A = cat(c1, c1, c1; dims=3)
H = histeq(A)
println(size(H))
