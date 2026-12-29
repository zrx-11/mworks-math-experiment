# 第十四次作业 第 1 题
# 对 text.png / rice.png / coins.png 用四种算子提取边界并比较
using TyImageProcessing, PyCall

const plt = pyimport("matplotlib.pyplot")
plt.rcParams["axes.unicode_minus"] = false

const RES = raw"C:\Users\Public\TongYuan\.julia\packages\TyImageProcessing\dbkWx\resources"
const OUT = raw"C:\Users\asus\DoubaoWork\chats\2026-12-15\第十四次作业\运行截图"

# 读入并转成 [0,1] 的灰度矩阵
function load_gray(fn)
    I = imread(joinpath(RES, fn))
    G = ndims(I) == 3 ? im2gray(I) : I
    G = Float64.(G)
    G ./= maximum(G)
    return G
end

# 每幅图的 Canny 双阈值（其余算子用默认阈值）
jobs = [("text.png",  [0.05, 0.12]),
        ("rice.png",  [0.02, 0.06]),
        ("coins.png", [0.05, 0.12])]

println("=== 第 1 题：三幅图像四种算子边缘点数 ===")
println(rpad("图像", 14), rpad("尺寸", 12), rpad("Sobel", 8), rpad("Prewitt", 9),
        rpad("Roberts", 9), "Canny")

for (fn, ct) in jobs
    G = load_gray(fn)
    Es = Any[imedge(G, "Sobel"),
             imedge(G, "Prewitt"),
             imedge(G, "Roberts"),
             imedge(G, "Canny"; thresh = ct)]
    ns = [count(!iszero, E) for E in Es]
    println(rpad(fn, 14), rpad(string(size(G)), 12),
            rpad(ns[1], 8), rpad(ns[2], 9), rpad(ns[3], 9), ns[4])

    imgs = Any[G]; append!(imgs, Es)
    titles = ["Original", "Sobel", "Prewitt", "Roberts", "Canny $(ct)"]
    fig, axs = plt.subplots(1, 5, figsize = (16, 3.2))
    for i in 1:5
        axs[i].imshow(imgs[i], cmap = "gray")
        axs[i].set_title(titles[i], fontsize = 10)
        axs[i].axis("off")
    end
    fig.tight_layout()
    stem = split(fn, ".")[1]
    fig.savefig(joinpath(OUT, "结果1_$(stem)_四算子对比.png"), dpi = 160)
    plt.close(fig)
    println("  已保存 结果1_$(stem)_四算子对比.png")
end

println()
println("结论：三幅图上 Canny 的轮廓最完整；text 看线宽，rice 看低对比度处的闭合性，coins 看是否只剩单圈。")
