P = [0.0 0.4 0.7 1.0; 1.0 0.0 0.5 0.9]
n = size(P,2) - 1
println(P[:,1])
println(P[:,end])
println(n .* (P[:,2] .- P[:,1]))
println(n .* (P[:,end] .- P[:,end-1]))
