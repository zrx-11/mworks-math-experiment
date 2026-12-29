using TySymbolicMath
@variables x
f = x^3 + 2*x
df = derivative(f, x)
println(df)
println(substitute(df, x, 1))
