using TySymbolicMath
@variables x
f = sin(x)*exp(x)
df = derivative(f, x)
println(df)
println(substitute(df, x, 0))
