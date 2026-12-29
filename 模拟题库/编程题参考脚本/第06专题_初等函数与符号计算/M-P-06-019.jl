using TySymbolicMath
@variables x y
f = x^2*y + sin(y)
println(derivative(f, x))
println(derivative(f, y))
