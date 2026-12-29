using TySymbolicMath
@variables x

# 第十次作业 第1题
# f(x) = x^3 + x^2 在区间 [-π, π] 上的前 11 个傅里叶系数（n = 5）
# 即 a0, a1..a5, b1..b5，共 1 + 5 + 5 = 11 个
f = x^3 + x^2
n = 5

a0 = int(f, x, -pi, pi) / pi
println("a0 = ", a0)

for k in 1:n
    ak = int(f * cos(k*x), x, -pi, pi) / pi
    bk = int(f * sin(k*x), x, -pi, pi) / pi
    println("a", k, " = ", ak)
    println("b", k, " = ", bk)
end
