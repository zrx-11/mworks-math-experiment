using LinearAlgebra
A = [2 1 0; 1 3 1; 0 1 4]
B = [1 2 1; 0 1 2; 2 0 1]
b = [1, 2, 3]

println(begin println(tr(A)); det(A) end)
