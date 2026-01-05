clear; clc; close all;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Передаточная функция РАЗОМКНУТОЙ системы
% % 1.1) без астатизма
% num = conv([1 2], [1 4]);      % (s+2)(s+4) = s^2 + 6s + 8
% den = conv([1 6], [1 2 2.94]); % (s+6)(s^2 + 2s + 2.94)
% 
% % 1.2) с астатизмом
% % num = conv([1 2], [1 4]);
% % den = conv([1 6 0], [1 2 2.94]);
% 
% % 2) с астатизмом, с дополнительным полюсом
% % num = conv([1 15], conv([1 2], [1 4]));
% % den = conv([1 6 0], [1 2 2.94]);
% 
% % 3) с астатизмом и другими комплексными полюсами
% % a = -0.23; b = 1.51;
% % num = conv([1 2], [1 4]);
% % den = conv([1 6 0], [1, 2*(-a), a^2+b^2]);

% num_sys = conv([1 2], [1 4]);
% den_sys = conv([1 0], conv([1 -1], [1 6]));
% W = tf(num_sys, den_sys);
% 
% num_sys = conv([1 2], [1 4]);
% den_sys = conv([1 0], conv([1 -1], [1 6]));
% K = tf(num_sys, den_sys);
% 
% T_open = W*K;


sys_num = conv([1 2], [1 4]);    % (s+2)(s+4) = s^2 + 6s + 8
sys_den = conv([1 0], conv([1 -1], [1 6]));  % s(s-1)(s+6) = s^3 + 5s^2 - 6s
W = tf(sys_num, sys_den);
% Регулятор
% K = 0.1;
% T = 10;
% ksi = 5;
% num = [T^2 2*ksi*T 1];
% den = [1 0];
% W_reg = tf(K * num, den);
K = 10;
K_i = 1;
K_d = 1;
W_reg = tf(K, 1) + tf([K_d 0], 1) + tf(K_i, [1 0]);
% Итог
T_open = W*W_reg;


k1 = 0.5;
k2 = 1.5;

T1 = feedback(T_open, 1);
T2 = feedback(T_open * k1, 1);
T3 = feedback(T_open * k2, 1);

sim_time = 0:0.01:20;

% Получение данных переходного процесса для всех систем с одинаковым временем
[y1, t1] = step(T1, sim_time);
[y2, t2] = step(T2, sim_time);
[y3, t3] = step(T3, sim_time);

info1 = stepinfo(T1);
info2 = stepinfo(T2);
info3 = stepinfo(T3);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure('Position', [100, 100, 900, 600]);
hold on;

brush_width = 2.5;

% Графики с разными стилями линий и оттенками синего
plot(t1, y1, 'b-', 'LineWidth', brush_width);       % исходная - сплошная синяя
plot(t2, y2, 'Color', [0.4 0.6 0.8], 'LineStyle', ':', 'LineWidth', brush_width);
plot(t3, y3, 'Color', [0.2 0.4 0.9], 'LineStyle', ':', 'LineWidth', brush_width);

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

% Определяем общие пределы по осям
all_t = [t1; t2; t3];
all_y = [y1; y2; y3];
ax.XLim = [0, max(all_t)];
ax.YLim = [0, max(all_y) * 1.1];

% Легенда в правом верхнем углу (исправление проблемы с расположением)
legend('k = 1.0 (исходная)', sprintf('k = %.1f', k1), sprintf('k = %.1f', k2), ...
       'FontSize', 12, 'FontWeight', 'bold', 'Location', 'northeast');

% Единая аннотация с характеристиками всех трех систем
text_str = sprintf(['(k=1.0) η = %.1f%%, Tпп = %.3f с\n' ...
                   '(k=%.1f) η = %.1f%%, Tпп = %.3f с\n' ...
                   '(k=%.1f) η = %.1f%%, Tпп = %.3f с'], ...
                   info1.Overshoot, info1.SettlingTime, ...
                   k1, info2.Overshoot, info2.SettlingTime, ...
                   k2, info3.Overshoot, info3.SettlingTime);

% Аннотация остается в правом нижнем углу (не изменяем расположение)
annotation('textbox', ...
           [0.2, 0.15, 0.31, 0.13], ... % [x, y, width, height] в нормализованных координатах
           'String', text_str, ...
           'FontSize', 13, ...
           'FontWeight', 'bold', ...
           'BackgroundColor', 'white', ...
           'EdgeColor', 'black', ...
           'LineWidth', 1.5, ...
           'VerticalAlignment', 'middle', ...
           'HorizontalAlignment', 'left');

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
disp(text_str)

fprintf('y2(end) / y1(end) = %f, y3(end) / y1(end) = %f\n', y2(end) / y1(end), y3(end) / y1(end));

fprintf('y1(end) = %f, y2(end) = %f, y3(end) = %f\n', y1(end), y2(end), y3(end));
