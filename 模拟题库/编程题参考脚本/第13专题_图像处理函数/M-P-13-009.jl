using TyImageProcessing
A = rand(10, 20)
B = imrotate(A, 30, "bilinear", "crop")
println(size(B))
