function f(x)
    if x >= 0
        return x^2 + 1
    else
        return 2*x - 1
    end
end
println(f(-2))
println(f(3))
