using TySymbolicMath
@variables x
f = cos(x)^2
a0 = int(f, x, -pi, pi)/pi
println("a0=", a0)
for k = 1:5
    an = int(f*cos(k*x), x, -pi, pi)/pi
    bn = int(f*sin(k*x), x, -pi, pi)/pi
    println("n=", k, " an=", an, " bn=", bn)
end
