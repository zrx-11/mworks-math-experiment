% bezier4.m
% 绘制以 P0~P4 为控制顶点的 4 次 Bezier 曲线
% 控制顶点（按题目坐标）：
%   P0 = (0.8, 1.00), P1 = (0.0, 0.99), P2 = (0.5, 0.50),
%   P3 = (1.0, 0.01), P4 = (0.2, 1.00)

clear; clc; close all;

% 每一行是一个控制顶点的 (x, y) 坐标
P = [0.8  1.00;
     0.0  0.99;
     0.5  0.50;
     1.0  0.01;
     0.2  1.00];

n = size(P, 1) - 1;            % Bezier 曲线次数 n = 4
t = linspace(0, 1, 301)';      % 参数 t，列向量

% 4 次 Bernstein 基的矩阵形式：
%   [B0(t) B1(t) B2(t) B3(t) B4(t)] = [1 t t^2 t^3 t^4] * M^T
% 其中 M 的行 i 对应 B_{i-1,4}(t) 在幂基下的系数
M = [1  -4   6  -4   1;
     0   4 -12  12  -4;
     0   0   6 -12   6;
     0   0   0   4  -4;
     0   0   0   0   1];

T = [ones(size(t)), t, t.^2, t.^3, t.^4];   % 301 x 5，每行为 [1 t t^2 t^3 t^4]
B = T * M';                                % 301 x 5，每行为 5 个 Bernstein 基函数值
C = B * P;                                 % 301 x 2，曲线上各点的 (x, y) 坐标

% 绘图：曲线、控制多边形、控制点
figure('Color', 'w');
plot(C(:,1), C(:,2), 'b-', 'LineWidth', 2);
hold on;
plot(P(:,1), P(:,2), 'r--', 'LineWidth', 1.2);
plot(P(:,1), P(:,2), 'ro', 'MarkerFaceColor', 'r', 'MarkerSize', 6);
for i = 1:(n + 1)
    text(P(i,1) + 0.02, P(i,2) + 0.02, ...
         sprintf('P%d(%.2f,%.2f)', i - 1, P(i,1), P(i,2)), 'FontSize', 9);
end
hold off;

legend({'4次Bezier曲线', '控制多边形', '控制点'}, 'Location', 'southwest');
title('4次Bezier曲线');
xlabel('x');
ylabel('y');
grid on;
axis equal;
xlim([min(P(:,1)) - 0.15, max(P(:,1)) + 0.15]);
ylim([min(P(:,2)) - 0.15, max(P(:,2)) + 0.15]);

% 验证端点：C(1) 应等于 P0，C(end) 应等于 P4
fprintf('C(0)   = (%.4f, %.4f), P0 = (%.4f, %.4f)\n', C(1,1), C(1,2), P(1,1), P(1,2));
fprintf('C(1)   = (%.4f, %.4f), P4 = (%.4f, %.4f)\n', C(end,1), C(end,2), P(5,1), P(5,2));

saveas(gcf, 'bezier4.png');
disp('图像已保存到 bezier4.png');
