using TyImageProcessing
A = rand(10, 20)
B = imrotate(A, 90)
println(size(B))
