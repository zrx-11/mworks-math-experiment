A = [1 1; 1 1]
b = ['1', '2']
println(rank(A), " ", rank([A b]))
println(rref([A b]))
println(A\b)
