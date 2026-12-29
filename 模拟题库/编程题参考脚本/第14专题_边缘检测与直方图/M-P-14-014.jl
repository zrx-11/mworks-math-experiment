using TyImageProcessing, Statistics
G = UInt8.(100 .+ rand(0:20, 100, 100))
H = histeq(G)
println(std(Float64.(G)), " ", std(Float64.(H)))
