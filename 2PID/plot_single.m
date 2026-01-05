clear; clc; close all;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Передаточная функция РАЗОМКНУТОЙ системы
% num = conv([1 2], [1 4]);      % (s+2)(s+4) = s^2 + 6s + 8
% den = conv([1 6], [1 2 2.94]); % (s+6)(s^2 + 2s + 2.94)
zeta = 0.788;
T = 0.1051;
m = [T^2, 2*T*zeta, 1];
num = 1;
den = m;

T_open = tf(num, den);
T_closed = feedback(T_open, 1); % Замкнутая система

% Получение данных переходного процесса
[y, t] = step(T_closed);
info = stepinfo(T_closed);

y_steady = y(end); % Установившееся значение
deviation = 0.02 * abs(y_steady); % Допустимое отклонение 2%
upper_bound = y_steady + deviation; % Верхняя граница
lower_bound = y_steady - deviation; % Нижняя граница

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure('Position', [100, 100, 900, 600]);
hold on;
brush_width = 2.5;
% а) Основной график переходного процесса
plot(t, y, 'b-', 'LineWidth', brush_width);

% б) Зона допустимого отклонения (2%)
plot([min(t), max(t)], [upper_bound, upper_bound], 'k--', 'Color', [0.5 0.5 0.5], 'LineWidth', 1);
plot([min(t), max(t)], [lower_bound, lower_bound], 'k--', 'Color', [0.5 0.5 0.5], 'LineWidth', 1);

grid on;
hold off;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Настройка осей с увеличенными шрифтами
xlabel('t, с', 'FontSize', 16, 'FontWeight', 'bold');
ylabel('y(t)', 'FontSize', 16, 'FontWeight', 'bold');
title('', 'FontSize', 18, 'FontWeight', 'bold');

% Увеличение шрифта у чисел на осях
ax = gca;
ax.FontSize = 14;
ax.FontWeight = 'bold';
ax.LineWidth = 1.5;
ax.XLim = [0, max(t)]; % Ограничение по X от 0

% Характеристики ПП
text_str = sprintf(['Перерегулирование: %.1f%%\n' ...
                   'Время переходного процесса (по 2%%): %.3f с'], ...
                   info.Overshoot, info.SettlingTime);
annotation('textbox', ...
           'String', text_str, ...
           'FontSize', 13, ...
           'FontWeight', 'bold', ...
           'BackgroundColor', 'white', ...
           'EdgeColor', 'black', ...
           'LineWidth', 1.5, ...
           'VerticalAlignment', 'middle', ...
           'HorizontalAlignment', 'left');
