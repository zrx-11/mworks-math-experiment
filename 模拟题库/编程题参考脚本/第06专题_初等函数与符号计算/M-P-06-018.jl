using TySymbolicMath
@variables x
f = x^2*exp(2*x)
d2 = derivative(derivative(f, x), x)
println(d2)
println(substitute(d2, x, 0))
