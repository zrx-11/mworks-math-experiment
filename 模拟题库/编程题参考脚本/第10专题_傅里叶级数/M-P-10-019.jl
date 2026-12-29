using TySymbolicMath
@variables x
# f(x)=x 在 [-pi,pi] 上的前 5 项部分和
x0 = 0.5
S = 0.0
for k = 1:5
    S += 2*(-1)^(k+1)/k * sin(k*x0)
end
println(S)
