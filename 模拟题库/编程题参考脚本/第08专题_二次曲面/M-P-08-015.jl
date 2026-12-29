using TyPlot
fx = (u,v) -> u
fy = (u,v) -> u.^2
fz = (u,v) -> v
figure()
fmesh(fx, fy, fz, [-2 2 -2 2]);
title("parabolic cylinder")
