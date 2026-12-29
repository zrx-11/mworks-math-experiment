function isprime(n)
    if n < 2
        return false
    end
    for k = 2:isqrt(n)
        if n % k == 0
            return false
        end
    end
    return true
end
println(isprime(97))
println(isprime(100))
