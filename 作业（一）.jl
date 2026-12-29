A=(5*2+1.3-0.8)*10/25
x=[1 3 5 2]
y=2*x .+ 5
t=[1 3;5 7]
s= sin(10*t)*exp(-4^2*t)
@show A
@show x
@show y
@show t
@show s

t=[1 3;5 7]
s1= sin.(10*t).*exp.(-4^2*t)
s2= sin(10*t).*exp(-4^2*t)
@show s1
@show s2

function fact(n)
    # 函数fact(n) 计算正整数n的阶乘
    output = 1
    for i = 1:n
        output = output*i
    end
    return output
end
@show fact(4)
