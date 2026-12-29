P = [0.0 1 1 0; 0 0 1 1; 0 1 1 0]
t = 0.5
p = zeros(3)
for i = 0:3
    p .+= binomial(3,i)*t^i*(1-t)^(3-i) .* P[:,i+1]
end
println(p)
