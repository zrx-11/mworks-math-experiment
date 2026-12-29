using TyImageProcessing
A = rand(10, 20)
B = imresize(A, 2)
println(size(A))
println(size(B))
