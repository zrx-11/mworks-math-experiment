using TyPlot
a=1; b=2
fx = (u,v) -> a.*u.*cos.(v)
fy = (u,v) -> b.*u.*sin.(v)
fz = (u,v) -> u.^2
figure()
fmesh(fx, fy, fz, [0 2 0 2*pi]);
title("椭圆抛物面 椭圆抛物面（不同参数）")
