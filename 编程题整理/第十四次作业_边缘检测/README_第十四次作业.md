# 第十四次作业（2026）脚本与截图

## 文件清单

```
第十四次作业\
├─ sy14_1.jl                     第 1 题：text / rice / coins 四算子对比
├─ sy14_2.jl                     第 2 题：tire.tif 阈值扫描 + 选定阈值出图
├─ sy14_3.jl                     第 3 题：snowflakes 四算子对比
├─ 运行截图\
│   ├─ 结果1_text_四算子对比.png
│   ├─ 结果1_rice_四算子对比.png
│   ├─ 结果1_coins_四算子对比.png
│   ├─ 结果2_tire_阈值扫描.png
│   ├─ 结果2_tire_最佳阈值0.20.png
│   ├─ 结果3_snowflakes_四算子对比.png
│   └─ 控制台_第1~3题.txt          原始控制台文本
├─ 源码截图\
│   ├─ 源码1_第1题 三图像四算子.jl.png
│   ├─ 源码2_第2题 tire阈值扫描.jl.png
│   ├─ 源码3_第3题 snowflakes四算子.jl.png
│   ├─ 运行输出1_第1题 边缘点数统计.png
│   ├─ 运行输出2_第2题 阈值扫描结果.png
│   └─ 运行输出3_第3题 边缘点数统计.png
└─ README_第十四次作业.md
```

## 运行方式

Syslab 2026b 桌面版，脚本中用到的示例图直接从 TyImageProcessing 自带的 resources 目录读：

```julia
const RES = raw"C:\Users\Public\TongYuan\.julia\packages\TyImageProcessing\dbkWx\resources"
```

三个脚本互不依赖，可单独 `include`，也可整段粘进脚本编辑器运行。运行前不需要额外 `using`，脚本内已 `using TyImageProcessing, PyCall`。

## 参数与结论

### 第 1 题

| 图像 | 尺寸 | Sobel | Prewitt | Roberts | Canny（双阈值） |
|---|---|---|---|---|---|
| text.png | 256×256 | 5001 | 4873 | 5221 | 3498（[0.05,0.12]） |
| rice.png | 256×256 | 4169 | 3360 | 1502 | 5951（[0.02,0.06]） |
| coins.png | 246×300 | 2684 | 2619 | 3457 | 1491（[0.05,0.12]） |

- text：Sobel / Prewitt 把笔画提成内外双线，线宽翻倍；Roberts 断口多；Canny 单像素连续。**Canny 最好**。
- rice：Prewitt 在左下低对比度处漏检，Roberts 只剩半圈，Canny 靠滞后连接基本全闭合。**Canny 最好，Sobel 次之**。
- coins：Sobel / Prewitt 内外双圈且混入币面浮雕，Roberts 颗粒化，Canny 只剩单圈闭合圆。**Canny 最好**。

### 第 2 题

Sobel + `thresh` 扫描（边缘点数）：

| thresh | 0.05 | 0.08 | 0.10 | 0.12 | 0.15 | 0.20 | 0.25 | 0.30 | 0.40 |
|---|---|---|---|---|---|---|---|---|---|
| 点数 | 13240 | 11457 | 9522 | 8375 | 7177 | **5656** | 4587 | 3579 | 1096 |

**选定 thresh = 0.20**：外胎缘、胎面花纹、轮毂圆保留完整，背景散点基本消失，占全图 11.89%。低于 0.15 背景噪点明显，高于 0.25 外胎缘开始断开。

实测现象：0.05 及以下阈值不起作用（点数恒为 13240），说明内部梯度幅值已归一化，低阈值段没有区分度。

### 第 3 题

snowflakes.png（110×370，平均灰度 0.068，低对比度、轻微离焦）：

| Sobel | Prewitt | Roberts | Canny [0.02,0.06] |
|---|---|---|---|
| 1172 | 1193 | 1546 | 966 |

**Canny 最好**：高斯平滑 + 双阈值滞后连接，雪片能围成闭合小环；Sobel / Prewitt 出现方块状伪边缘，Roberts 最碎。Canny 阈值抬到 [0.03,0.09] 只剩 529 点，大半漏检。

## 参数上的坑

- Canny 的 `thresh` 必须是**长度 2 的数组**（`[低,高]`），给标量会报 "thresh 参数必须是长度为 2 的数组"。
- Sobel / Prewitt / Roberts 只能给**标量**阈值，给数组会报错。
- `rgb2gray` 对灰度矩阵会报 "MAP 必须为 m×3 的数组"，彩色图转灰度请用 `im2gray`。
- 图窗里的中文标题需要 matplotlib 的中文字体，否则变方块；本作业的图统一用英文标注，避免这个问题。