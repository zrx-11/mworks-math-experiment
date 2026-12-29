using TyImageProcessing
A = rand(50, 60)
B = imresize(A, [100, 200])
println(size(B))
