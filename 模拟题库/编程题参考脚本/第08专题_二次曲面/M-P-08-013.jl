using TyPlot
a=2; b=1.5
fx = (u,v) -> a.*cos.(u)
fy = (u,v) -> b.*sin.(u)
fz = (u,v) -> v
figure()
fmesh(fx, fy, fz, [0 2*pi -2 2]);
title("椭圆柱面 椭圆柱面")
