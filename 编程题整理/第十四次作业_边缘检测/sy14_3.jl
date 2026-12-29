# 第十四次作业 第 3 题
# snowflakes.png：四种算子提取边界并比较
using TyImageProcessing, PyCall

const plt = pyimport("matplotlib.pyplot")
const RES = raw"C:\Users\Public\TongYuan\.julia\packages\TyImageProcessing\dbkWx\resources"
const OUT = raw"C:\Users\asus\DoubaoWork\chats\2026-12-15\第十四次作业\运行截图"

I = imread(joinpath(RES, "snowflakes.png"))
G = ndims(I) == 3 ? im2gray(I) : I
G = Float64.(G)
G ./= maximum(G)
println("snowflakes.png 尺寸 = ", size(G), "，平均灰度 = ", round(sum(G) / length(G), digits = 4))

ct = [0.02, 0.06]
Es = Any[imedge(G, "Sobel"),
         imedge(G, "Prewitt"),
         imedge(G, "Roberts"),
         imedge(G, "Canny"; thresh = ct)]

println()
println("=== 第 3 题：四种算子的边缘点数 ===")
for (name, E) in zip(["Sobel", "Prewitt", "Roberts", "Canny $(ct)"], Es)
    println(rpad(name, 22), count(!iszero, E))
end

imgs = Any[G]; append!(imgs, Es)
titles = ["Original", "Sobel", "Prewitt", "Roberts", "Canny $(ct)"]
fig, axs = plt.subplots(1, 5, figsize = (16, 3.2))
for i in 1:5
    axs[i].imshow(imgs[i], cmap = "gray")
    axs[i].set_title(titles[i], fontsize = 10)
    axs[i].axis("off")
end
fig.tight_layout()
fig.savefig(joinpath(OUT, "结果3_snowflakes_四算子对比.png"), dpi = 160)
plt.close(fig)
println()
println("已保存 结果3_snowflakes_四算子对比.png")
println("结论：Canny 的雪片轮廓连续闭合，Sobel/Prewitt 出现方块状伪边缘，Roberts 最碎。")
