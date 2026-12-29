using TyImageProcessing
G = zeros(20,20); G[:,11:20] .= 1.0
G = G .+ 0.05 .* rand(20,20)
for th in ([0.05,0.1], [0.1,0.2], [0.2,0.35], [0.3,0.5])
    E = imedge(G, "Canny"; thresh=th)
    println(th, " -> ", count(!iszero, E))
end
