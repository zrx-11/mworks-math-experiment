using TySymbolicMath
@variables x
D = Differential(x)
f = x^3 + 2*x
df = expand_derivatives(D(f))
println(df)
