function carpet!(rects, x0, y0, w, h, depth)
    if depth == 0
        push!(rects, (x0, y0, w, h))
        return
    end
    w3 = w / 3; h3 = h / 3
    for i = 0:2, j = 0:2
        if !(i == 1 && j == 1)
            carpet!(rects, x0 + i*w3, y0 + j*h3, w3, h3, depth-1)
        end
    end
end
rects = Tuple{Float64,Float64,Float64,Float64}[]
carpet!(rects, 0.0, 0.0, 1.0, 1.0, 4)
println(length(rects))
