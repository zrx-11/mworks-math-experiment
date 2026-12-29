using TyPlot
a=1; b=2; c=3
fx = (u,v) -> a.*sin.(u).*cos.(v)
fy = (u,v) -> b.*sin.(u).*sin.(v)
fz = (u,v) -> c.*cos.(u)
figure()
fmesh(fx, fy, fz, [0 pi 0 2*pi]);
title("椭球面 扁椭球面")
