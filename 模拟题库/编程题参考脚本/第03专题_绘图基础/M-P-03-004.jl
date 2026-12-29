x = collect(range(-2, 2, length=200))
figure()
subplot(1,2,1); plot(x, x.^2); title("x^2")
subplot(1,2,2); plot(x, x.^3); title("x^3")
