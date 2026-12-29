A = [1 2 1; 2 4 0; 3 6 1]
println(rank(A))
R, p = rref(A)
println(R)
println(p)
