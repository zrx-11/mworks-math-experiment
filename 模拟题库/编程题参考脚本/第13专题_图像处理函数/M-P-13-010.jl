using TyImageProcessing
A = rand(20, 20)
B = imrotate(A, -45, "bilinear")
println(size(B))
