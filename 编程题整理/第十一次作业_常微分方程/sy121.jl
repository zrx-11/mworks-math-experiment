using TySymbolicMath
@variables x y(x)
D = Differential(x)

# 第十一次作业 第1题：初值问题 y' + 3y = 8，y(0) = 2
eqn = D(y) + 3*y == 8
cond = substitute(y, x, 0) == 2
S = dsolve(eqn, cond)
println(S)
