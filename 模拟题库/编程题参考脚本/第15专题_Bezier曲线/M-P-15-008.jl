using TyPlot
P = [0.0 0.4 0.7 1.0; 1.0 0.0 0.5 0.9]
function bezier(P, t)
    n = size(P,2) - 1
    p = zeros(size(P,1))
    for i = 0:n
        p .+= binomial(n,i)*t^i*(1-t)^(n-i) .* P[:,i+1]
    end
    return p
end
ts = collect(0:0.01:1)
pts = zeros(length(ts), 2)
for (k,t) in enumerate(ts)
    pts[k,:] = bezier(P, t)
end
plot(pts[:,1], pts[:,2], "b-")
hold("on")
plot(P[1,:], P[2,:], "r--o")
axis("equal")
