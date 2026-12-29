using TyImageProcessing, TyPlot
G = rand(40, 60)
figure()
subplot(2,2,1); imshow(G); title("原图")
subplot(2,2,2); imshow(imcomplement(G)); title("反色")
subplot(2,2,3); imshow(imresize(G, 1.5)); title("放大")
subplot(2,2,4); imshow(imrotate(G, 30)); title("旋转")
