using TyImageProcessing
c1 = zeros(2,2); c2 = fill(0.5,2,2); c3 = ones(2,2)
A = cat(c1, c2, c3; dims=3)
J = imcomplement(A)
println(size(J))
println(J[1,1,:])
