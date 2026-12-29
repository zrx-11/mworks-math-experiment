using TyImageProcessing
using TyPlot

# 从磁盘读入图像
I = imread("tire.tif")

# 求轮廓（imedge 返回二值轮廓矩阵；彩色图像先转灰度）
if ndims(I) == 3
    I = rgb2gray(I)
end
BW = imedge(I)

# 在同一个窗口中左显示原图、右显示轮廓
figure()
subplot(1, 2, 1)
imshow(I)
title("原图 tire.tif")
subplot(1, 2, 2)
imshow(BW)
title("tire.tif 的轮廓")
