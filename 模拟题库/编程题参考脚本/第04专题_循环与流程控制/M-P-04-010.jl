s = 0
for i = 1:12
    if i % 3 == 0
        continue
    end
    s += i
end
println(s)
