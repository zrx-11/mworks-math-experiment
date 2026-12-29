using TySymbolicMath
@variables x

# 第3题：cosx 展开为 (x-π/3) 的幂级数，前10项（Order=10 → 最高9次）
R3 = taylor_series(cos(x), x, ExpansionPoint=pi/3, Order=10)
println(R3)
