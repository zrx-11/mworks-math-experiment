using TyPlot
a=1; b=1.5; c=2
fx1 = (u,v) -> a.*cosh.(u)
fy1 = (u,v) -> b.*sinh.(u).*cos.(v)
fz1 = (u,v) -> c.*sinh.(u).*sin.(v)
fx2 = (u,v) -> -a.*cosh.(u)
figure()
fmesh(fx1, fy1, fz1, [0 1.5 0 2*pi]);
hold("on")
fmesh(fx2, fy1, fz1, [0 1.5 0 2*pi]);
title("双叶双曲面 双叶双曲面（不同参数）")
