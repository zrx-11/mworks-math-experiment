using TySymbolicMath
@variables x
f = atan(x)
df = derivative(f, x)
println(df)
println(substitute(df, x, 1))
