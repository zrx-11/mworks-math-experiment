function find_N(target)
    s = 0.0
    n = 0
    while s <= target
        n += 1
        s += 1 / n
    end
    return n, s
end

N9, s9 = find_N(9)
println("N9 = ", N9, "，前", N9, "项和 = ", s9)
N20, s20 = find_N(20)
println("N20 = ", N20, "，前", N20, "项和 = ", s20)