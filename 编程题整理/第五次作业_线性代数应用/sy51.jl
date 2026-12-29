# === 第1题：向量组的秩与极大无关组 ===
A1 = [3 1 -1 2;
      -5 1 3 -4;
      2 0 1 -1;
      1 -5 3 -3]
R1, p1 = rref(A1)
println("=== 第1(1)题 ===")
println("秩 = ", length(p1))
println("极大无关组为第 ", p1, " 列")
display(R1)

A2 = [2 0 14 4 6;
      1 2 7 2 5;
      3 -1 0 -1 1;
      0 0 3 1 2]
R2, p2 = rref(A2)
println("=== 第1(2)题 ===")
println("秩 = ", length(p2))
println("极大无关组为第 ", p2, " 列")
display(R2)