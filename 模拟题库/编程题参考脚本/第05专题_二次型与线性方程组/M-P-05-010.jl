A = [2 1; 1 3]
b = ['5', '10']
println(rank(A), " ", rank([A b]))
println(rref([A b]))
println(A\b)
