# 第十五次作业（2026）脚本与截图

## 文件清单

```
第十五次作业\
├─ sy15_1.jl                     第 1 题：2 次 Bezier 曲线（P0 P1 P2）
├─ sy15_2.jl                     第 2 题：3 次 Bezier 曲线（P0 P1 P2 P3）
├─ sy15_3.jl                     第 3 题：二段 3 次 Bezier 曲线（7 个顶点）
├─ sy15_4.jl                     第 4 题：4 次 Bezier 矩阵形式推导 + 数值验证（无图）
├─ sy15_5.jl                     第 5 题：4 次 Bezier 曲线（P0 P1 P3 P5 P6，矩阵形式绘图）
├─ sy15_5_matlab.m               第 5 题等价的 MATLAB 代码（仅对照，未在 MATLAB 中运行）
├─ 运行截图\
│   ├─ 结果1_2次Bezier曲线.png
│   ├─ 结果2_3次Bezier曲线.png
│   ├─ 结果3_两段3次Bezier曲线.png
│   ├─ 结果5_4次Bezier曲线.png
│   └─ 控制台_第1题.txt ~ 控制台_第5题.txt      原始控制台文本
├─ 源码截图\
│   ├─ 源码1_第1题 2次Bezier曲线.jl.png
│   ├─ 源码2_第2题 3次Bezier曲线.jl.png
│   ├─ 源码3_第3题 两段3次Bezier曲线.jl.png
│   ├─ 源码4_第4题 4次Bezier矩阵形式推导.jl.png
│   ├─ 源码5_第5题 4次Bezier曲线.jl.png
│   ├─ 运行输出1_第1题 2次Bezier曲线.png
│   ├─ 运行输出2_第2题 3次Bezier曲线.png
│   ├─ 运行输出3_第3题 两段3次Bezier曲线.png
│   ├─ 运行输出4_第4题 矩阵形式与数值验证.png
│   └─ 运行输出5_第5题 4次Bezier曲线.png
├─ render_assets.py              源码截图 / 控制台输出截图的渲染脚本（过程文件）
├─ README_第十五次作业.md
└─ 第十五次作业_答案.md
```

## 运行方式

Syslab 2026b 桌面版 / Julia 1.10.10，每个脚本独立，可单独打开运行；脚本内已 `using TyPlot, PyCall, Printf`，结果图写到脚本所在目录的 `运行截图\`（用 `@__DIR__` 拼接，脚本换个目录也能跑）。

命令行复现（本机实测用的配方）：

```powershell
$env:JULIA_DEPOT_PATH='C:\Users\Public\TongYuan\.julia'
Remove-Item Env:PYTHONPATH, Env:PYTHONHOME -ErrorAction SilentlyContinue
$env:PYTHON='C:\Users\Public\TongYuan\.julia\miniforge3\python.exe'
& 'C:\Users\Public\TongYuan\julia-1.10.10\bin\julia.exe' --startup-file=no .\sy15_1.jl
```

## 各题实测结果

| 题号 | 脚本 | 曲线 | 关键数值 |
|---|---|---|---|
| 1 | sy15_1.jl | 2 次，P0(0,1) P1(0.4,0) P2(1,0.8) | C(0.5)=(0.4500, 0.4500)；最低点 (41/81, 4/9)≈(0.5062, 0.4444) |
| 2 | sy15_2.jl | 3 次，P0(0,1) P1(0.4,0) P2(0.7,0.5) P3(1,0.9) | C(0.5)=(0.5375, 0.4250)；最低点≈(0.472, 0.415)；与 de Casteljau 最大偏差 2.22e-16 |
| 3 | sy15_3.jl | 二段 3 次：P0P1P2P3 / P3P4P5P6 | 两段在 P3(0.5,0.5) 相接；两段切向量均为 (1.50, −0.15) → C1 连续（差 1.67e-16） |
| 4 | sy15_4.jl | 推导 4 次 Bezier 的 5×5 系数矩阵 M | 与 Bernstein 定义 101 点比对最大偏差 1.78e-15 |
| 5 | sy15_5.jl | 4 次，P0(0.8,1) P1(0,0.99) P3(0.5,0.5) P5(1,0.01) P6(0.2,1) | C(0.5)=(0.5000, 0.5625)；与 Bernstein 最大偏差 1.78e-15；曲线在 (0.412, 0.732) 附近自交 |

- 第 4 题系数矩阵

  ```
   1   0   0   0   0
  -4   4   0   0   0
   6 -12   6   0   0
  -4  12 -12   4   0
   1  -4   6  -4   1
  ```

- 第 5 题题干只给了 5 个顶点（标号 P0 P1 P3 P5 P6，沿用第 3 题的编号），按题目列出顺序作为 4 次 Bezier 的 5 个控制顶点，没有把 P2、P4 补进去。

## 这次踩到的坑

- TyPlot 的 `plot` 每次会覆盖当前坐标轴，后画的曲线会把先画的冲掉；叠加多条曲线必须先 `hold("on")`（返回 PyObject，加分号）。
- Julia 字符串插值里 `$n，` 会把全角逗号吞进变量名，报 `interpolated variable $n ends with invalid character "，"`，要写 `$(n)，`。
- 脚本顶层在 `for` 循环里给全局变量累加会触发 soft scope 报错（`Assignment to C1 in soft scope is ambiguous`），累加逻辑封装进函数即可（sy15_1~3 都是这么写的）。
- `savefig` 只认 `.syslabfig`，PNG 用同一进程里的 `pyimport("matplotlib.pyplot").savefig`；`figure()` 默认灰底，`plt.gcf().set_facecolor("white")` 后才是白底。
- 源码注释里别用 `ᵀ`（U+1D40）这类微软雅黑缺字形的字符，渲染源码截图时会变成方框；写成 `transpose(...)`。
- 图标题、图例、坐标轴统一用英文，避免 matplotlib 无中文字体时变方块；控制顶点标注 `P0…` 短标签不受影响。

---

**知识库导航**：[编程题总览](../00_编程题总览.md) · [完整答案](第十五次作业_答案.md) · [对应选择题](../../选择题整理/第15次测验_Bezier曲线.md)
