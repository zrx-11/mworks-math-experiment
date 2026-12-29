# === 第2题：二次型化标准型 ===
B1 = [2 2 -2; 2 3 0; -2 0 1]
V1, d1 = eig(B1)
println("=== 第2(1)题 ===")
println("特征值（标准型系数）：", diag(d1))
println("正交变换矩阵：")
display(V1)

B2 = [0 1 1; 1 0 1; 1 1 0]
V2, d2 = eig(B2)
println("=== 第2(2)题 ===")
println("特征值（标准型系数）：", diag(d2))
println("正交变换矩阵：")
display(V2)

B3 = [1 -2 -4; -2 4 -2; -4 -2 1]
V3, d3 = eig(B3)
println("=== 第2(3)题 ===")
println("特征值（标准型系数）：", diag(d3))
println("正交变换矩阵：")
display(V3)