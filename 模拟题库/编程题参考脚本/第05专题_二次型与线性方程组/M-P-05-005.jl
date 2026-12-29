P = [1 -2 -4; -2 4 -2; -4 -2 1]
X, D = eig(P)
println(P)
println(D)
println(diag(D))
