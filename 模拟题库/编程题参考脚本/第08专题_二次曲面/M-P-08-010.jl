using TyPlot
a=1; b=2
fx = (u,v) -> a.*u
fy = (u,v) -> b.*v
fz = (u,v) -> u.^2 .- v.^2
figure()
fmesh(fx, fy, fz, [-2 2 -2 2]);
title("双曲抛物面 双曲抛物面（不同参数）")
