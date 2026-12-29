using TyPlot
P = [0.0 1 2 3 4; 0.0 2 0 1 0]
ts = collect(0:0.01:1)
pts = zeros(length(ts),2)
for (k,t) in enumerate(ts)
    p = zeros(2)
    for i = 0:4
        p .+= binomial(4,i)*t^i*(1-t)^(4-i) .* P[:,i+1]
    end
    pts[k,:] = p
end
plot(pts[:,1], pts[:,2], "b-")
hold("on")
plot(P[1,:], P[2,:], "r--o")
axis("equal")
