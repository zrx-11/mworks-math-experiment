using TySymbolicMath
@variables x
f = log(x)
df = derivative(f, x)
println(df)
println(substitute(df, x, 2))
