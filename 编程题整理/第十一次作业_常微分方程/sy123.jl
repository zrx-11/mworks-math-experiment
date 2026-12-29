using TySymbolicMath
@variables x y(x)
D = Differential(x)

# 第十一次作业 第3题：求四阶齐次方程 y^(4) - 2y''' + y'' = 0 的通解
eqn = (D^4)(y) - 2*(D^3)(y) + (D^2)(y) == 0
S = dsolve(eqn)
println(S)
