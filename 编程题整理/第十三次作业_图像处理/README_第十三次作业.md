# 第十三次作业（图像处理）说明

## 文件清单

| 文件 | 对应题目 | 内容 |
| --- | --- | --- |
| sy141.jl | 第 1 题 | 读 tire.tif，1×2 窗口左原图、右轮廓 |
| sy142.jl | 第 2 题 | 读 saturn.png，2×2 窗口：原图 / 灰度 / 顺时针45° bilinear 全部显示 / 逆时针30° bicubic 保持大小 |
| sy143.jl | 第 3 题 | 读 cameraman.tif，1×3 窗口：原图 / 放大1.5倍 bilinear / 800×600 bicubic |
| sy144.jl | 第 4 题 | 读 westconcordaerial.png，放大 2 倍，以 BMP 写入磁盘 |
| tire.tif / saturn.png / cameraman.tif / westconcordaerial.png | —— | 题目要求的原始图像，取自 Syslab 自带资源 |
| 运行截图/ | —— | 在 Syslab 的 Julia 内核中实际运行后导出的图窗截图 |
| westconcordaerial.bmp | 第 4 题 | 程序实际写出的结果文件（738×788，RGB） |

## 运行方式

四个脚本都用相对文件名读图，因此**必须把四个图像文件与 .jl 放在同一个工作目录下**再运行；
否则 imread 会报"文件不存在"。

## 关键 API 与口径

1. **读图 / 显示**：`imread("文件名")`、`imshow(I)`；`subplot(m,n,p)` 按行优先编号，第一格是第 1 行第 1 列。
2. **轮廓**：本题用 `imedge(I)` 返回二值轮廓矩阵，再 `imshow` 到右子图。
   - 说明：Syslab 的 `edge(I)` 是"边算边显示"的绘图型函数，会自己新建图窗并返回 `nothing`，
     无法塞进 `subplot` 的指定子图，所以组合式排版改用等价的 `imedge`（同样是 Sobel 默认）。
   - `edge` / `imedge` 只接受灰度或二值图像，彩色图先 `rgb2gray`。
3. **旋转**：`imrotate(I, angle, method, bbox)`
   - 正角度＝逆时针，顺时针要传负角度（所以第 2 题顺时针 45 度写成 `-45`）。
   - `method`：`"nearest"`(默认) / `"bilinear"` / `"bicubic"` / `"lanczos"`。
   - `bbox`：`"loose"`(默认，不裁剪、全部显示) / `"crop"`(裁剪成与原图同样大小)。
     第 2 题左下一幅"全部显示"用默认 loose；右下一幅"保持大小不变"用 `"crop"`。
4. **缩放**：`imresize(I, scale)` 按倍数；`imresize(I, [rows, cols])` 指定行列尺寸。
   插值方法用关键字：`imresize(I, 1.5; method="bilinear")`。
   注意 `[800,600]` 是 **800 行、600 列**，不是宽×高。
5. **写文件**：`imwrite(J, "westconcordaerial.bmp")` 按扩展名推断格式，不需要另传格式参数。

## 实际运行结果

| 题目 | 结果 |
| --- | --- |
| 第 1 题 | tire.tif 205×232 灰度；轮廓图正常显示 |
| 第 2 题 | saturn.png 256×256×3；顺时针45°(loose) 画布变大、整幅可见；逆时针30°(crop) 保持 256×256，边缘被裁 |
| 第 3 题 | cameraman.tif 256×256；放大 1.5 倍得 384×384；`[800,600]` 得 800×600 |
| 第 4 题 | 原图 394×369×3 → 放大 2 倍 788×738×3；BMP 已成功写出并由 PIL 校验可正常打开 |

## 运行环境

- MWORKS.Syslab 2026b（Julia 1.10.10 内核）
- TyImageProcessing（图像读写、imedge、imrotate、imresize、imwrite）
- TyPlot（figure、subplot、imshow、title）

---

**知识库导航**：[编程题总览](../00_编程题总览.md) · [对应选择题](../../选择题整理/第13次测验_图像处理函数.md)
