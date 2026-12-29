using TyImageProcessing
using TyPlot

RGB = imread("saturn.png")

# 转灰度图像
G = rgb2gray(RGB)

# 顺时针 45 度（角度取负值），bilinear，全部显示（loose 为默认）
R1 = imrotate(RGB, -45, "bilinear", "loose")

# 逆时针 30 度，bicubic，保持输出图像大小不变（crop）
R2 = imrotate(RGB, 30, "bicubic", "crop")

figure()
subplot(2, 2, 1)
imshow(RGB)
title("原图 saturn.png")

subplot(2, 2, 2)
imshow(G)
title("灰度图像")

subplot(2, 2, 3)
imshow(R1)
title("顺时针45度 bilinear 全部显示")

subplot(2, 2, 4)
imshow(R2)
title("逆时针30度 bicubic 保持大小")
