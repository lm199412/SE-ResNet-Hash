% ============================================================
% 遥感图像哈希检索 PR曲线 绘图脚本
% ============================================================
clc; clear; close all;

% 1. 准备数据 (请在这里替换为你自己的真实实验数据！)
% 假设 x 轴是 Recall (0 到 1)
x = 0:0.1:1; 

% --- 模拟数据 (请替换) ---
% Ours (SE-Hash): 效果最好
y_ours   = [1.00, 0.98, 0.96, 0.92, 0.86, 0.80, 0.72, 0.61, 0.50, 0.39, 0.30];
% ResNet-Base: 基准
y_resnet = [0.99, 0.96, 0.93, 0.88, 0.81, 0.75, 0.66, 0.56, 0.45, 0.34, 0.25];
% DSH: 对比算法1
y_dsh    = [0.96, 0.92, 0.87, 0.80, 0.72, 0.64, 0.55, 0.46, 0.36, 0.26, 0.18];
% LSH: 传统算法 (效果最差)
y_lsh    = [0.90, 0.85, 0.80, 0.75, 0.65, 0.55, 0.45, 0.35, 0.25, 0.15, 0.10];

% 2. 创建画布
figure('Color', 'w', 'Position', [100, 100, 600, 500]); % 白色背景，尺寸 600x500
hold on; box on; grid on;

% 3. 定义颜色 (RGB格式，比默认颜色更柔和专业)
color_ours   = [0.85, 0.33, 0.10]; % 深红色/朱红
color_resnet = [0.47, 0.67, 0.19]; % 墨绿色
color_dsh    = [0.93, 0.69, 0.13]; % 深黄色/金色
color_lsh    = [0.00, 0.45, 0.74]; % 深蓝色

% 4. 绘图 (带标记点)
% LineWidth 设置为 2 (加粗)
% MarkerSize 设置为 8 (标记点变大)
p1 = plot(x, y_ours,   '-o', 'Color', color_ours,   'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'w');
p2 = plot(x, y_resnet, '-^', 'Color', color_resnet, 'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'w');
p3 = plot(x, y_dsh,    '-d', 'Color', color_dsh,    'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'w');
p4 = plot(x, y_lsh,    '--s','Color', color_lsh,    'LineWidth', 2, 'MarkerSize', 8, 'MarkerFaceColor', 'w'); % LSH用虚线

% 5. 设置坐标轴属性 (关键步骤！)
% 字体设为 Times New Roman, 字号 12
set(gca, 'FontName', 'Times New Roman', 'FontSize', 12, 'LineWidth', 1.5);

% 设置坐标轴标签
%xlabel('Recall (查全率)', 'FontName', '宋体');
xlabel('Recall (查全率)', 'FontName', 'SimSun', 'FontSize', 12, 'FontWeight', 'bold');
ylabel('Precision (查准率)', 'FontName', 'SimSun', 'FontSize', 12, 'FontWeight', 'bold');

% 设置范围
xlim([0 1]);
ylim([0 1.05]);
set(gca, 'XTick', 0:0.1:1);
set(gca, 'YTick', 0:0.1:1);

% 6. 设置图例 (Legend)
hLegend = legend([p1, p2, p3, p4], ...
    'Ours (SE-Hash)', ...
    'ResNet-Base', ...
    'DSH', ...
    'LSH', ...
    'Location', 'SouthWest'); % 左下角
set(hLegend, 'FontName', 'Times New Roman', 'FontSize', 11, 'EdgeColor', 'none'); % 去掉图例边框更简洁

% 7. 导出高清图片
% 自动保存为 300 DPI 的 png 图片
print(gcf, 'Figure4_PR_Curve.png', '-dpng', '-r300');
fprintf('高清图片 Figure4_PR_Curve.png 已保存！\n');