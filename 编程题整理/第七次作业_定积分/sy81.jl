using TySymbolicMath
@variables x a b c

# 第1题：求下列函数的积分
# 1) ∫(x⁵ + x³ - √x/4) dx
I1 = int(x^5 + x^3 - sqrt(x)/4, x)
println("1) ", I1)

# 2) ∫sin(ax)sin(bx)sin(cx) dx
I2 = int(sin(a*x)*sin(b*x)*sin(c*x), x)
println("2) ", I2)

# 3) ∫₀¹ xeˣ/(1+x)² dx
I3 = int(x*exp(x)/(1+x)^2, x, 0, 1)
println("3) ", I3)

# 4) ∫₀ᵃ x²√(a²-x²) dx (a>0)
I4 = int(x^2*sqrt(a^2-x^2), x, 0, a)
println("4) ", I4)

# 5) ∫₀^π x sin⁶x cos⁴x dx
I5 = int(x*sin(x)^6*cos(x)^4, x, 0, pi)
println("5) ", I5)

# 6) ∫₀^(π/4) (1+sin²x)/cos⁴x dx
I6 = int((1+sin(x)^2)/cos(x)^4, x, 0, pi/4)
println("6) ", I6)

# 7) ∫₀¹ x√((1+x)/(1-x)) dx
I7 = int(x*sqrt((1+x)/(1-x)), x, 0, 1)
println("7) ", I7)

# 8) ∫₀^(π/4) e^(2x) sin²x dx
I8 = int(exp(2*x)*sin(x)^2, x, 0, pi/4)
println("8) ", I8)
