using TySymbolicMath
@variables x

# 第2题：F(x)=∫₀^(x²) e^(-t²)dt，求∫_{-2}³ x²F'(x)dx
# 由变上限积分求导公式：F'(x)=2x·e^(-x⁴)
# 被积函数：x²·F'(x) = 2x³·e^(-x⁴)
R2 = int(2*x^3*exp(-x^4), x, -2, 3)
println("结果：", R2)
