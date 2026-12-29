using TyPlot
a=2; b=2; c=2
figure()
subplot(2,2,1)
fmesh((u,v)->a.*sin.(u).*cos.(v), (u,v)->b.*sin.(u).*sin.(v), (u,v)->c.*cos.(u), [0 pi 0 2*pi]);
title("ellipsoid")
subplot(2,2,2)
fmesh((u,v)->a.*cosh.(u).*cos.(v), (u,v)->b.*cosh.(u).*sin.(v), (u,v)->c.*sinh.(u), [-1.5 1.5 0 2*pi]);
title("one-sheet")
subplot(2,2,3)
fmesh((u,v)->a.*u.*cos.(v), (u,v)->b.*u.*sin.(v), (u,v)->u.^2, [0 2 0 2*pi]);
title("elliptic paraboloid")
subplot(2,2,4)
fmesh((u,v)->a.*u, (u,v)->b.*v, (u,v)->u.^2 .- v.^2, [-2 2 -2 2]);
title("hyperbolic paraboloid")
