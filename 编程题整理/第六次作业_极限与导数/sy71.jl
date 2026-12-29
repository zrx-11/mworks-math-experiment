using TySymbolicMath
@variables x

# 1) F1 = lim(x→0) arctan(x)/x
F1 = limit(atan(x)/x, x, 0)
println("F1 = ", F1)

# 2) F2 = lim(x→0) ((1+x)/(1-x))^(1/x)
F2 = limit(((1+x)/(1-x))^(1/x), x, 0)
println("F2 = ", F2)

# 3) F3 = lim(x→0) x*log(1+x)/sin(x^2)
F3 = limit(x*log(1+x)/sin(x^2), x, 0)
println("F3 = ", F3)

# 4) F4 = lim(x→∞) arctan(x)/x
F4 = limit(atan(x)/x, x, Inf)
println("F4 = ", F4)

# 5) F5 = lim(x→1) (1/(1-x) - 1/(1-x^3))
F5 = limit(1/(1-x) - 1/(1-x^3), x, 1)
println("F5 = ", F5)
