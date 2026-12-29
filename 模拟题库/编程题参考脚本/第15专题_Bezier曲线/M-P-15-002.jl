P = [0.0 0.4 0.7 1.0; 1.0 0.0 0.5 0.9]
function bez(P, t)
    n = size(P,2)-1
    p = zeros(2)
    for i = 0:n
        p .+= binomial(n,i)*t^i*(1-t)^(n-i) .* P[:,i+1]
    end
    p
end
for t in (0.25, 0.5, 0.75)
    println(t, " -> ", bez(P, t))
end
