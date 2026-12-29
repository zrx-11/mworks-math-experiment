using TySymbolicMath
@variables x

# 第十次作业 第2题
# 通用程序：输入函数 f 和系数个数 n，计算 [-π, π] 上的全部傅里叶系数
# 输出 a0, a1..an, b1..bn
function fourier(f, n)
    a0 = int(f, x, -pi, pi) / pi
    println("a0 = ", a0)
    for k in 1:n
        ak = int(f * cos(k*x), x, -pi, pi) / pi
        bk = int(f * sin(k*x), x, -pi, pi) / pi
        println("a", k, " = ", ak)
        println("b", k, " = ", bk)
    end
    return a0
end

# 示例调用：f(x) = x^3 + x^2，系数个数 n = 5
f = x^3 + x^2
fourier(f, 5)
