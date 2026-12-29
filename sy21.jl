include("sy1sj.jl")

X6 = B * inv(A)
X7 = A \ b'
X8, D = eig(X6)
X9 = B^2 * inv(A)^2
println("X6 = "); display(X6)
println("X7 = "); display(X7)
println("X8 = "); display(X8)
println("D = "); display(D)
println("X9 = "); display(X9)
