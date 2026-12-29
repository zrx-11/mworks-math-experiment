function mypow(x, n)
    n == 0 ? 1 : x * mypow(x, n - 1)
end
println(mypow(2, 10))
