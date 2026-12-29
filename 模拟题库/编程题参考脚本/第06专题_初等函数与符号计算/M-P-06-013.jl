using TySymbolicMath
@variables x
f = x^4
d2 = derivative(derivative(f, x), x)
println(d2)
println(substitute(d2, x, 1))
