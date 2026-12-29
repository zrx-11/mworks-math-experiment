A = [1 2; 3 4]
b = ['5', '11']
println(rank(A), " ", rank([A b]))
println(rref([A b]))
println(A\b)
