figure(1)
x=-10:0.1:10;
y=3*x.^4 + x.^2 .- 1;
plot(x,y)
title("1-1: f(x)=3x^4+x^2-1")

figure(2)
function f2(x)
    return sin(x)+x
end
fplot(f2,[-5,5])
title("1-2: f(x)=sinx+x")

figure(3)
function f3(x)
    return x^2*exp(-x^2)
end
ezplot(f3,[-5,5])
title("1-3: f(x)=x^2 e^{-x^2}")

figure(4)
function f4(x)
    return log10(x+sqrt(1+x^2))
end
function df4(x)
    return 1/(log(10)*sqrt(1+x^2))
end
fplot(f4,[-3,3])
hold("on")
fplot(df4,[-3,3])
title("1-4: f(x)及导函数")

figure(5)
t1 = 0:0.1:6*pi;
x1 = cos.(t1);
y1 = sin.(t1);
z1 = t1;
plot3(x1, y1, z1)
title("2-1: 螺旋线")

figure(6)
t2 = 0:0.05:2*pi;
x2 = (1 .+ cos.(t2)) ./ 2;
y2 = sin.(t2) ./ 2;
z2 = sqrt.((1 .- cos.(t2)) ./ 2);
plot3(x2, y2, z2)
title("2-2: 空间交线")

figure(7)
X,Y = meshgrid2(-3:0.1:3,-3:0.1:3)
Z = X.^2 - Y.^2
mesh(X,Y,Z)
title("3: z=x^2-y^2")

figure(8)
y = 0.2:0.1:2;
r = 1 ./ y;
cylinder(r, 40)
axis("equal")
title("4: y=1/x旋转曲面")
