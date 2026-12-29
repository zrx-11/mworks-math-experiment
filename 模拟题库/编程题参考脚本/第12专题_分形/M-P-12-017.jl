using TyPlot
function koch_angle(p1, p2, depth, ang)
    if depth == 0
        return [p1'; p2']
    end
    d = (p2 - p1) / 3
    a = p1 + d; b = p1 + 2d
    R = [cos(ang) -sin(ang); sin(ang) cos(ang)]
    c = a + R * d
    return vcat(koch_angle(p1, a, depth-1, ang)[1:end-1, :], koch_angle(a, c, depth-1, ang)[1:end-1, :], koch_angle(c, b, depth-1, ang)[1:end-1, :], koch_angle(b, p2, depth-1, ang))
end
pts = koch_angle([0.0,0.0], [2.0,0.0], 4, pi/4)
println(length(pts))
plot(pts[:,1], pts[:,2], "b-")
axis("equal")
