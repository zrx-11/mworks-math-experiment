using TyPlot
r=2
fx = (u,v) -> r.*sin.(u).*cos.(v)
fy = (u,v) -> r.*sin.(u).*sin.(v)
fz = (u,v) -> r.*cos.(u)
figure()
fmesh(fx, fy, fz, [0 pi 0 2*pi]);
title("球面 球面")
