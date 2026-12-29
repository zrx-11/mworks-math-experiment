using TySymbolicMath
@variables x

# 1) y1 = cos^3(x) - cos(3x)
y1 = cos(x)^3 - cos(3x)
dy1 = derivative(y1, x)
println("y1' = ", expand_derivatives(dy1))

# 2) y2 = x*sin(x)*log(x)
y2 = x*sin(x)*log(x)
dy2 = derivative(y2, x)
println("y2' = ", expand_derivatives(dy2))

# 3) y3 = (x*exp(x) - 1)/sin(x)
y3 = (x*exp(x) - 1)/sin(x)
dy3 = derivative(y3, x)
println("y3' = ", expand_derivatives(dy3))

# 4) y = exp(x)*cos(x), 求 y^(4)
y4 = exp(x)*cos(x)
dy4 = derivative(derivative(derivative(derivative(y4, x), x), x), x)
println("y^(4) = ", expand_derivatives(dy4))

# 5) y = x^2*sin(2x), 求 y^(20)
y5 = x^2*sin(2x)
function nth_derivative(f, x, n)
    for i in 1:n
        f = derivative(f, x)
    end
    return f
end
dy5 = nth_derivative(y5, x, 20)
println("y^(20) = ", expand_derivatives(dy5))
