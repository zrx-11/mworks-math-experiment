using TySymbolicMath
@variables x
# f(x)=x^2 在 [-pi,pi] 上的部分和
x0 = 0.5
S = 2*pi^2/6
for k = 1:10
    S += 4*(-1)^k/k^2 * cos(k*x0)
end
println(S)
