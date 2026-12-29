A = [1 2 3; 1 3 5; 2 5 8]
println(rank(A))
R, p = rref(A)
println(R)
println(p)
