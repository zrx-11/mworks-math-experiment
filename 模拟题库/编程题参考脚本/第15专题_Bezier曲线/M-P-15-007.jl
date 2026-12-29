using TyPlot
P = [0.0 0.4 1.0; 1.0 0.0 0.8]
ts = collect(0:0.01:1)
pts = zeros(length(ts), 2)
for (k,t) in enumerate(ts)
    pts[k,:] = (1-t)^2 .* P[:,1] .+ 2t*(1-t) .* P[:,2] .+ t^2 .* P[:,3]
end
plot(pts[:,1], pts[:,2], "b-")
hold("on")
plot(P[1,:], P[2,:], "r--o")
axis("equal")
