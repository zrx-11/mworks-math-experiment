% sy15_5_matlab.m —— 第 5 题：4 次 Bezier 曲线（MATLAB 写法）
% 控制顶点：P0=(0.8,1.0)  P1=(0.0,0.99)  P3=(0.5,0.5)  P5=(1.0,0.01)  P6=(0.2,1.0)
% 说明：这是题干“编制 MATLAB 程序”对应的 MATLAB 代码，与 sy15_5.jl 算法等价。
%       本机只装了 MWORKS.Syslab，本文件未在 MATLAB 中实际运行；
%       实测结果与运行截图以 Julia 脚本 sy15_5.jl 为准。

clear; clc; close all;

% 控制顶点：每列一个点，顺序 P0, P1, P3, P5, P6
P = [0.8  0.0  0.5  1.0  0.2;
     1.0  0.99 0.5  0.01 1.0];

% 4 次 Bezier 曲线的系数矩阵
M = [ 1   0   0   0  0;
     -4   4   0   0  0;
      6 -12   6   0  0;
     -4  12 -12   4  0;
      1  -4   6  -4  1];

t = linspace(0, 1, 201)';
T = [ones(size(t)) t t.^2 t.^3 t.^4];     % 201×5
C = T * M * P';                           % 201×2，每行为曲线上的点 C(t)

fprintf('t        x        y\n');
for k = [1 51 101 151 201]
    fprintf('%.2f  %8.4f %8.4f\n', t(k), C(k, 1), C(k, 2));
end

figure;
plot(C(:, 1), C(:, 2), 'b-', 'LineWidth', 2); hold on;
plot(P(1, :), P(2, :), 'k--', 'LineWidth', 1);
plot(P(1, :), P(2, :), 'ro', 'MarkerSize', 6);
text(P(1, 1) + 0.015, P(2, 1) + 0.035, 'P0');
text(P(1, 2) + 0.02,  P(2, 2) + 0.03,  'P1');
text(P(1, 3) - 0.02,  P(2, 3) - 0.07,  'P3');
text(P(1, 4) + 0.02,  P(2, 4) + 0.01,  'P5');
text(P(1, 5) + 0.02,  P(2, 5) + 0.035, 'P6');
xlabel('x'); ylabel('y');
title('Quartic Bezier curve (n = 4)');
legend('Bezier curve', 'Control polygon', 'Control points', 'Location', 'southwest');
grid on; box on;
xlim([-0.08 1.15]); ylim([-0.10 1.10]);