using TyPlot
a=1; b=2; c=1.5
fx = (u,v) -> a.*cosh.(u).*cos.(v)
fy = (u,v) -> b.*cosh.(u).*sin.(v)
fz = (u,v) -> c.*sinh.(u)
figure()
fmesh(fx, fy, fz, [-1.5 1.5 0 2*pi]);
title("单叶双曲面 单叶双曲面（不同参数）")
