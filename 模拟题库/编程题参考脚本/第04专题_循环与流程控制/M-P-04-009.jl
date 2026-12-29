s = 0
for i = 1:10
    if i % 3 == 0
        continue
    end
    s += i
end
println(s)
