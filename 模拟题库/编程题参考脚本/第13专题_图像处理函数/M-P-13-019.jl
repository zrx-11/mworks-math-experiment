using TyImageProcessing, TyPlot
G = rand(20, 30)
figure()
subplot(1,3,1); imshow(G); title("x1")
subplot(1,3,2); imshow(imresize(G, 1.5)); title("x1.5")
subplot(1,3,3); imshow(imresize(G, 2)); title("x2")
