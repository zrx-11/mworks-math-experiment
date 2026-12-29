using TyImageProcessing
G = rand(30, 40)
H = imresize(G, 2)
J = imrotate(H, 15, "bilinear", "crop")
imwrite(J, "mock_rot.png")
println(size(J))
