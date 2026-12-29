function tri!(tris, p1, p2, p3, depth)
    if depth == 0
        push!(tris, [p1, p2, p3])
        return
    end
    m12 = (p1 + p2) / 2; m23 = (p2 + p3) / 2; m31 = (p3 + p1) / 2
    tri!(tris, p1, m12, m31, depth-1)
    tri!(tris, m12, p2, m23, depth-1)
    tri!(tris, m31, m23, p3, depth-1)
end
tris = Vector{Vector{Vector{Float64}}}()
tri!(tris, [0.0,0.0], [1.0,0.0], [0.5, sqrt(3)/2], 4)
println(length(tris))
