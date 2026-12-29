# 第十四次作业 第 2 题
# tire.tif：调整阈值，得到较好的边界图并给出阈值
using TyImageProcessing, PyCall

const plt = pyimport("matplotlib.pyplot")
plt.rcParams["axes.unicode_minus"] = false
const RES = raw"C:\Users\Public\TongYuan\.julia\packages\TyImageProcessing\dbkWx\resources"
const OUT = raw"C:\Users\asus\DoubaoWork\chats\2026-12-15\第十四次作业\运行截图"

I = imread(joinpath(RES, "tire.tif"))
G = Float64.(I)
G ./= maximum(G)
println("tire.tif 尺寸 = ", size(G), "，灰度归一化到 [0,1]")

# 扫描阈值
ts = [0.05, 0.08, 0.10, 0.12, 0.15, 0.20, 0.25, 0.30, 0.40]
println()
println("=== 第 2 题：Sobel 算子不同阈值下的边缘点数 ===")
println(rpad("thresh", 10), "边缘点数")
for t in ts
    E = imedge(G, "Sobel"; thresh = t)
    println(rpad(string(t), 10), count(!iszero, E))
end

# 阈值扫描图
sel = [0.08, 0.10, 0.15, 0.20, 0.25, 0.30]
fig, axs = plt.subplots(2, 4, figsize = (14, 7.5))
axs[1].imshow(G, cmap = "gray")
axs[1].set_title("Original")
axs[1].axis("off")
for (k, t) in enumerate(sel)
    E = imedge(G, "Sobel"; thresh = t)
    ax = axs[k + 1]
    ax.imshow(E, cmap = "gray")
    ax.set_title("thresh=$(t)  n=$(count(!iszero,E))", fontsize = 9)
    ax.axis("off")
end
fig.tight_layout()
fig.savefig(joinpath(OUT, "结果2_tire_阈值扫描.png"), dpi = 150)
plt.close(fig)
println("已保存 结果2_tire_阈值扫描.png")

# 选定阈值 0.20
best = 0.20
Ebest = imedge(G, "Sobel"; thresh = best)
println()
println("选定阈值 = ", best, "，此时边缘点数 = ", count(!iszero, Ebest),
        "，占全图 ", round(100 * count(!iszero, Ebest) / length(G), digits = 2), "%")

fig2, axs2 = plt.subplots(1, 2, figsize = (9, 4.2))
axs2[1].imshow(G, cmap = "gray")
axs2[1].set_title("tire.tif Original")
axs2[1].axis("off")
axs2[2].imshow(Ebest, cmap = "gray")
axs2[2].set_title("Sobel edge  thresh=$(best)")
axs2[2].axis("off")
fig2.tight_layout()
fig2.savefig(joinpath(OUT, "结果2_tire_最佳阈值0.20.png"), dpi = 160)
plt.close(fig2)
println("已保存 结果2_tire_最佳阈值0.20.png")



