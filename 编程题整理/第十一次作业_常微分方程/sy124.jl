using TySymbolicMath
@variables t x(t) y(t)
D = Differential(t)

# 第十一次作业 第4题：微分方程组初值问题
# 2x' + 4x - y' - y = e^t,  x(0) = 3/2
# x' + 3x + y = 0,          y(0) = 0
eqn = [2*D(x) + 4*x - D(y) - y == exp(t),
       D(x) + 3*x + y == 0]
cond = [substitute(x, t, 0) == 3//2,
        substitute(y, t, 0) == 0]
S = dsolve(eqn, cond)
println(S)
