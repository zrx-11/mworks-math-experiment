using TyImageProcessing, TyPlot
G = zeros(20,20); G[:,11:20] .= 1.0
methods = ["Sobel", "Prewitt", "Roberts", "Canny"]
figure()
for k = 1:4
    if methods[k] == "Canny"
        E = imedge(G, methods[k]; thresh=[0.1,0.3])
    else
        E = imedge(G, methods[k])
    end
    println(methods[k], " edges=", count(!iszero, E))
    subplot(2,2,k); imshow(E); title(methods[k])
end
