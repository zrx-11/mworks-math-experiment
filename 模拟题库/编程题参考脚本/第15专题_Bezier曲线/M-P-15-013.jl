P = [0.0 0.4 0.7 1.0; 1.0 0.0 0.5 0.9]
ts = collect(0:0.01:1)
xs = Float64[]; ys = Float64[]
for t in ts
    p = zeros(2)
    for i = 0:3
        p .+= binomial(3,i)*t^i*(1-t)^(3-i) .* P[:,i+1]
    end
    push!(xs, p[1]); push!(ys, p[2])
end
println(minimum(xs), " ", maximum(xs))
println(minimum(ys), " ", maximum(ys))
