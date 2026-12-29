using TyImageProcessing
using TyPlot

I = imread("cameraman.tif")

# 放大到 1.5 倍，bilinear 方法
J1 = imresize(I, 1.5; method="bilinear")

# 调整图像大小为 [800, 600]（800 行、600 列），bicubic 方法
J2 = imresize(I, [800, 600]; method="bicubic")

figure()
subplot(1, 3, 1)
imshow(I)
title("原图 cameraman.tif")

subplot(1, 3, 2)
imshow(J1)
title("放大1.5倍 bilinear")

subplot(1, 3, 3)
imshow(J2)
title("800x600 bicubic")
