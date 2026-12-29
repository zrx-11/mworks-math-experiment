P = [0 1 1; 1 0 1; 1 1 0]
X, D = eig(P)
println(P)
println(D)
println(diag(D))
