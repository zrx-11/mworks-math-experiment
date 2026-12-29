using TySymbolicMath
@variables x
f = exp(x)
df = derivative(f, x)
println(df)
println(substitute(df, x, 0))
