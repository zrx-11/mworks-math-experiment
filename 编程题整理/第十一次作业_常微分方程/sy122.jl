using TySymbolicMath
@variables x y(x)
D = Differential(x)

# 第十一次作业 第2题：初值问题 (1+x^2)y'' = 2xy'，y(0)=1，y'(0)=3
eqn = (1 + x^2) * (D^2)(y) == 2 * x * D(y)
cond = [substitute(y, x, 0) == 1, substitute(D(y), x, 0) == 3]
S = dsolve(eqn, cond)
println(S)
