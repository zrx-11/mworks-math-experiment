using TyPlot
function tree!(segs, x, y, len, ang, depth)
    if depth == 0
        return
    end
    x2 = x + len*cos(ang); y2 = y + len*sin(ang)
    push!(segs, ([x, y], [x2, y2]))
    tree!(segs, x2, y2, 0.7*len, ang + pi/6, depth-1)
    tree!(segs, x2, y2, 0.7*len, ang - pi/6, depth-1)
end
segs = Vector{Tuple{Vector{Float64},Vector{Float64}}}()
tree!(segs, 0.0, 0.0, 1.0, pi/2, 4)
println(length(segs))
figure()
for s in segs
    plot([s[1][1], s[2][1]], [s[1][2], s[2][2]], "b-")
    hold("on")
end
axis("equal")
