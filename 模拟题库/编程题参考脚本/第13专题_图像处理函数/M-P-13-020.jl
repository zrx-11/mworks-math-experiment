using TyImageProcessing, TyPlot
G = rand(30, 40)
angs = [0, 15, 30, 45]
figure()
for k = 1:4
    subplot(2, 2, k)
    imshow(imrotate(G, angs[k], "bilinear", "crop"))
    title(string(angs[k]) * "°")
end
