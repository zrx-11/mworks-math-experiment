using TySymbolicMath
@variables x
f = sin(x)^2
df = derivative(f, x)
println(df)
println(substitute(df, x, 0))
