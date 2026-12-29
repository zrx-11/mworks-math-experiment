using TyImageProcessing
G = zeros(20,20); G[:,11:20] .= 1.0
G = G .+ 0.05 .* rand(20,20)
E1 = imedge(G, "Canny"; thresh=[0.05,0.15])
E2 = imedge(G, "Canny"; thresh=[0.2,0.4])
println(count(!iszero, E1), " ", count(!iszero, E2))
