# === 第3题：判定正定性 ===
C1 = [-2 1 1; 1 -6 0; 1 0 -4]
_, e1 = eig(C1)
println("=== 第3(1)题 ===")
println("特征值：", diag(e1))
println("全小于0，故为负定")

C2 = [1 -1 2; -1 3 0; 2 0 9]
_, e2 = eig(C2)
println("=== 第3(2)题 ===")
println("特征值：", diag(e2))
println("全大于0，故为正定")