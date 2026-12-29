using TyPlot
P = [0.8 0.0 0.0 0.5 1.0 1.0 0.2; 1.0 0.99 0.55 0.5 0.45 0.01 1.0]
P1 = P[:,1:4]; P2 = P[:,4:7]
function bezier(P, t)
    n = size(P,2) - 1
    p = zeros(size(P,1))
    for i = 0:n
        p .+= binomial(n,i)*t^i*(1-t)^(n-i) .* P[:,i+1]
    end
    return p
end
ts = collect(0:0.01:1)
C1 = zeros(length(ts),2); C2 = zeros(length(ts),2)
for (k,t) in enumerate(ts)
    C1[k,:] = bezier(P1, t)
    C2[k,:] = bezier(P2, t)
end
plot(C1[:,1], C1[:,2], "b-")
hold("on")
plot(C2[:,1], C2[:,2], "r-")
plot([0.5], [0.5], "ko")
axis("equal")
