x = collect(range(-2, 2, length=200))
plot(x, x.^3)
xlim([-2, 2]); ylim([-8, 8])
grid("on")
