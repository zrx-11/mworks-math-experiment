using TyPlot
a=1; b=2; c=3
fx = (u,v) -> a.*u.*cos.(v)
fy = (u,v) -> b.*u.*sin.(v)
fz = (u,v) -> c.*u
figure()
fmesh(fx, fy, fz, [0 2 0 2*pi]);
title("二次锥面 二次锥面（不同参数）")
