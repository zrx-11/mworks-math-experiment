s = 0
for k = 1:100
    if k % 2 == 0
        s += k
    else
        s -= k
    end
end
println(s)
