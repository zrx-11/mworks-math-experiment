P = [2 2 -2; 2 3 0; -2 0 1]
X, D = eig(P)
println(P)
println(D)
println(diag(D))
