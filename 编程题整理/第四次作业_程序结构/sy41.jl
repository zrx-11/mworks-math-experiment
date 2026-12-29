function calc_for()
    s = 0
    for i = 1:100
        s += i
    end
    return s
end
println("for循环求和结果：", calc_for())

function calc_while()
    s = 0
    i = 1
    while i <= 100
        s += i
        i += 1
    end
    return s
end
println("while循环求和结果：", calc_while())