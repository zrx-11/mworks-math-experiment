using TySymbolicMath
@variables x

# 第3题：f(x)={1+x², x≤0; e^(-x), x>0}，求∫₁³ f(x-2)dx
# x≤2时 f=1+(x-2)²; x>2时 f=e^(-(x-2))

# 方法一：int 符号积分
R3a = int(1+(x-2)^2, x, 1, 2) + int(exp(-(x-2)), x, 2, 3)
println("int结果：", R3a)

# 方法二：quad 数值积分
f3(x) = x <= 2 ? 1+(x-2)^2 : exp(-(x-2))
q, e = quad(f3, 1, 3)
println("quad结果：", q, " 误差：", e)
