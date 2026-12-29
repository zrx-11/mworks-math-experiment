P = [0.0 1 2 3 4; 0.0 2 0 1 0]
t = 0.5
p = zeros(2)
for i = 0:4
    p .+= binomial(4,i)*t^i*(1-t)^(4-i) .* P[:,i+1]
end
println(p)
