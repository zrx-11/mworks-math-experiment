function s(n)
    n == 1 ? 1 : n + s(n - 1)
end
println(s(20))
