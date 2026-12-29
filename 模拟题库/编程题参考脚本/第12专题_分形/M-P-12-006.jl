using TyPlot
function koch(p1, p2, depth)
    if depth == 0
        return [p1'; p2']
    end
    d = (p2 - p1) / 3
    a = p1 + d; b = p1 + 2d
    R = [cos(pi/3) -sin(pi/3); sin(pi/3) cos(pi/3)]
    c = a + R * d
    return vcat(koch(p1, a, depth-1)[1:end-1, :], koch(a, c, depth-1)[1:end-1, :], koch(c, b, depth-1)[1:end-1, :], koch(b, p2, depth-1))
end
p1 = [0.0, 0.0]; p2 = [2.0, 0.0]; p3 = [1.0, sqrt(3)]
s1 = koch(p1, p2, 4)
s2 = koch(p2, p3, 4)
s3 = koch(p3, p1, 4)
pts = vcat(s1[1:end-1, :], s2[1:end-1, :], s3)
println(length(pts))
figure()
plot(pts[:,1], pts[:,2], "b-")
axis("equal")
title("Koch snowflake")
