t = 0.5
for i = 0:3
    B = binomial(3,i)*t^i*(1-t)^(3-i)
    println(B)
end
