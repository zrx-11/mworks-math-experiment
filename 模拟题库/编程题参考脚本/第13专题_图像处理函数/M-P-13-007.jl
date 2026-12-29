using TyImageProcessing
A = rand(10, 10)
B = imresize(A, 1.5; method="bilinear")
println(size(B))
