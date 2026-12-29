t = 0.3; n = 4; i = 1
B1 = binomial(n,i)*t^i*(1-t)^(n-i)
B2 = binomial(n,n-i)*(1-t)^(n-i)*t^i
println(B1, " ", B2, " ", B2-B1)
