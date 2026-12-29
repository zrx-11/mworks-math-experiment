using TyImageProcessing

I = imread("westconcordaerial.png")

# 放大 2 倍
J = imresize(I, 2)

# 以 BMP 格式写入磁盘（格式由文件名扩展名决定）
imwrite(J, "westconcordaerial.bmp")

println("原图尺寸：", size(I))
println("放大后尺寸：", size(J))
println("已写出文件：", joinpath(pwd(), "westconcordaerial.bmp"))
