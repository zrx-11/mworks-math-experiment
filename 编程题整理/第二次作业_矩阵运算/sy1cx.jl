include("sy1sj.jl")

X11 = A'
X12 = A + B
X13 = A - B
X14 = A * B

X21 = det(A)
X22 = det(B)

X31 = rank(A)
X32 = rank(B)

X4 = inv(A)

m, n = size(A)
C = zeros(m, n)
for i = 1:m
    for j = 1:n
        C[i,j] = A[i,j] * i * j
    end
end
println("X11 = A' = "); display(X11)
println("X12 = A+B = "); display(X12)
println("X13 = A-B = "); display(X13)
println("X14 = A*B = "); display(X14)
println("X21 = det(A) = "); display(X21)
println("X22 = det(B) = "); display(X22)
println("X31 = rank(A) = "); display(X31)
println("X32 = rank(B) = "); display(X32)
println("X4 = inv(A) = "); display(X4)
println("C = "); display(C)
