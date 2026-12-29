A = [1 2 3; 2 4 6; 1 1 1]
b = [1,2,3]
println(rank(A), " ", rank([A b]))
println(rref([A b]))
