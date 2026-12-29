using TySymbolicMath
@variables x
f = exp(x)
l = 1
a0 = int(f, x, -l, l)/l
println("a0=", a0)
for k = 1:3
    an = int(f*cos(k*pi*x/l), x, -l, l)/l
    bn = int(f*sin(k*pi*x/l), x, -l, l)/l
    println("n=", k, " an=", an, " bn=", bn)
end
