using TyPlot
a=2; b=1
fx = (u,v) -> a.*cosh.(u)
fy = (u,v) -> b.*sinh.(u)
fz = (u,v) -> v
figure()
fmesh(fx, fy, fz, [-1.5 1.5 -2 2]);
title("双曲柱面 双曲柱面")
