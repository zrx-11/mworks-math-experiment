P = [0.0 0.4 0.7 1.0; 1.0 0.0 0.5 0.9]
t = 0.5
Q = copy(P)
n = size(P,2)-1
for r = 1:n
    Q = (1-t) .* Q[:,1:end-1] .+ t .* Q[:,2:end]
end
p1 = Q[:,1]
p2 = zeros(2)
for i = 0:n
    p2 .+= binomial(n,i)*t^i*(1-t)^(n-i) .* P[:,i+1]
end
println(p1)
println(p2 .- p1)
