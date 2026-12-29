x = collect(0:0.5:2)
y = sin.(x).^2 .+ cos.(x).^2
println(y)
