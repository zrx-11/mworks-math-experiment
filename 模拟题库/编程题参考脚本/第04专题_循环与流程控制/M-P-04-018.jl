n = 20261229
s = 0
while n > 0
    s += n % 10
    n ÷= 10
end
println(s)
