using TyImageProcessing
A = rand(UInt8, 8, 8)
imwrite(A, "test_mock.png")
B = imread("test_mock.png")
println(B == A)
