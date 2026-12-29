# === 第4题：解方程组 ===
A4 = [1 1 3 -1;
      0 1 -1 1;
      1 1 2 2;
      1 -1 1 -1]
b4 = [-2; 1; 4; 0]
R4 = rref([A4 b4])
println("=== 第4题 ===")
display(R4)
x4 = A4 \ b4
println("唯一解：")
display(x4)