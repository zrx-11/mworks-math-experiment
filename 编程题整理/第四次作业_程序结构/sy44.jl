input(prompt="") = (print(prompt); readline())

function sum_gt10()
    s = 0.0
    for i = 1:10
        x = parse(Float64, input("请输入第$(i)个数："))
        if x > 10
            s += x
        end
    end
    return s
end
s = sum_gt10()
result = sqrt(s)
println("大于10的数之和 = ", s)
println("和的开方 = ", result)
