using TyImageProcessing
A = rand(100, 80)
B = imresize(A, 0.5)
println(size(A))
println(size(B))
