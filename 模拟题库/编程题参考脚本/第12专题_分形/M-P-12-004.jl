using TyPlot
function koch(p1, p2, depth)
    if depth == 0
        return [p1'; p2']
    end
    d = (p2 - p1) / 3
    a = p1 + d
    b = p1 + 2d
    R = [cos(pi/3) -sin(pi/3); sin(pi/3) cos(pi/3)]
    c = a + R * d
    return vcat(koch(p1, a, depth-1)[1:end-1, :],
                koch(a, c, depth-1)[1:end-1, :],
                koch(c, b, depth-1)[1:end-1, :],
                koch(b, p2, depth-1))
end
pts = koch([0.0, 0.0], [2.0, 0.0], 5)
println(length(pts))
figure()
plot(pts[:,1], pts[:,2], "b-")
axis("equal")
title("Koch curve depth 5")
