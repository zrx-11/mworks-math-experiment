using TyPlot

a, b, c = 2, 2, 2

# 1. 椭球面 x²/a² + y²/b² + z²/c² = 1
# 参数方程：x=a·sinφ·cosθ, y=b·sinφ·sinθ, z=c·cosφ
figure(1);
funx = (u,v)->a.*sin.(v).*cos.(u)
funy = (u,v)->b.*sin.(v).*sin.(u)
funz = (u,v)->c.*cos.(v)
fmesh(funx, funy, funz, [0 2*pi 0 pi]);
title("椭球面");

# 2. 单叶双曲面 x²/a² + y²/b² - z²/c² = 1
# 参数方程：x=a·cosh v·cosθ, y=b·cosh v·sinθ, z=c·sinh v
figure(2);
funx = (u,v)->a.*cosh.(v).*cos.(u)
funy = (u,v)->b.*cosh.(v).*sin.(u)
funz = (u,v)->c.*sinh.(v)
fmesh(funx, funy, funz, [0 2*pi -1.5 1.5]);
title("单叶双曲面");

# 3. 双叶双曲面 x²/a² - y²/b² - z²/c² = 1
# 参数方程：x=±a·cosh v, y=b·sinh v·cosθ, z=c·sinh v·sinθ
figure(3);
funx1 = (u,v)->a.*cosh.(v)
funy1 = (u,v)->b.*sinh.(v).*cos.(u)
funz1 = (u,v)->c.*sinh.(v).*sin.(u)
fmesh(funx1, funy1, funz1, [0 2*pi 0 1.5]);
hold("on");
funx2 = (u,v)->-a.*cosh.(v)
fmesh(funx2, funy1, funz1, [0 2*pi 0 1.5]);
hold("off");
title("双叶双曲面");

# 4. 椭圆抛物面 x²/a² + y²/b² = z
# 参数方程：x=a·v·cosθ, y=b·v·sinθ, z=v²
figure(4);
funx = (u,v)->a.*v.*cos.(u)
funy = (u,v)->b.*v.*sin.(u)
funz = (u,v)->v.^2
fmesh(funx, funy, funz, [0 2*pi 0 2]);
title("椭圆抛物面");

# 5. 双曲抛物面 x²/a² - y²/b² = z
# 参数方程：x=a·u, y=b·v, z=u²-v²
figure(5);
funx = (u,v)->a.*u
funy = (u,v)->b.*v
funz = (u,v)->u.^2 - v.^2
fmesh(funx, funy, funz, [-2 2 -2 2]);
title("双曲抛物面");
