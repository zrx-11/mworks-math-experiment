A = [1 1; 2 2]
b = ['2', '4']
println(rank(A), " ", rank([A b]))
println(rref([A b]))
println(A\b)
