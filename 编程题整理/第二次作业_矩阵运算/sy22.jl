include("sy1sj.jl")

# 1) 行向量组
a1 = A[1,:]
a2 = A[2,:]
a3 = A[3,:]
a4 = A[4,:]
a5 = A[5,:]
a6 = A[6,:]

# 2) 列向量组
b1 = A[:,1]
b2 = A[:,2]
b3 = A[:,3]
b4 = A[:,4]
b5 = A[:,5]
b6 = A[:,6]

# 3) 1,3,5行与2,4,6列交叉子矩阵
A3 = A[[1,3,5],[2,4,6]]

# 4) 12阶矩阵A4：左上A，右上6阶单位阵，左下6阶零阵，右下B
A4 = [A          eye(6);
      zeros(6,6)  B]

# 5) 行向量组正交规范化为A5，并验证
A5 = orth(A')'
# 验证：A5*A5'应为单位阵
verify_A5 = A5 * A5'

# 6) a1与a2的内积
A7 = dot(a1, a2)

# 7) 初等变换
E1 = copy(A)
E1[[1,4],:] = E1[[4,1],:]
E1[:,3] = E1[:,3] * 6
E1[5,:] = E1[5,:] + 10*E1[1,:]

# 8) B的列向量组极大无关组A9，其余向量线性表示
R, p = rref(B)
A9 = B[:, p]
# R中非主元列即为其余向量用极大无关组线性表示的系数
# 直接输出R即可看到表示关系

# 9) LU分解
A_test = [1 2 3; 4 0 6; 7 8 9]
L, U = lu(A_test)

# 10) 范数和条件数
Euclidean_norm = norm(A)
inf_norm = opnorm(A, Inf)
one_norm = opnorm(A, 1)
two_norm = opnorm(A, 2)
cond2 = cond(A, 2)
condInf = cond(A, Inf)
println("a1 = "); display(a1)
println("a2 = "); display(a2)
println("a3 = "); display(a3)
println("a4 = "); display(a4)
println("a5 = "); display(a5)
println("a6 = "); display(a6)
println("b1 = "); display(b1)
println("b2 = "); display(b2)
println("b3 = "); display(b3)
println("b4 = "); display(b4)
println("b5 = "); display(b5)
println("b6 = "); display(b6)
println("A3 = "); display(A3)
println("A4 = "); display(A4)
println("A5 = "); display(A5)
println("verify_A5 = A5*A5' = "); display(verify_A5)
println("A7 = "); display(A7)
println("E1 = "); display(E1)
println("R = "); display(R)
println("p = "); display(p)
println("A9 = "); display(A9)
println("L = "); display(L)
println("U = "); display(U)
println("Euclidean_norm = "); display(Euclidean_norm)
println("inf_norm = "); display(inf_norm)
println("one_norm = "); display(one_norm)
println("two_norm = "); display(two_norm)
println("cond2 = "); display(cond2)
println("condInf = "); display(condInf)
