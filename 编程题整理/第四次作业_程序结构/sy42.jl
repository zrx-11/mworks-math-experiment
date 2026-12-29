function f(x)
    if x > 0
        x^2
    else
        x^3
    end
end
x = -4:0.1:4
y = f.(x)
plot(x, y)