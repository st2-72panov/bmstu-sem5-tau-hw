%% Очистка и настройка
clear; clf; hold on; grid on; box on;

%% Параметры ограничений
beta_deg = 41.4;             % Угол в градусах
beta_rad = deg2rad(beta_deg); % Преобразование в радианы
sigma_min = -7.013;          % Минимальная допустимая действительная часть

%% Пределы отображения
x_max = 5;                  % Правая граница графика
x_min = -25;                % Левая граница графика  
y_max = 40;                 % Верхняя граница графика

%% 1. Отрисовка лучей под углом +/-beta (полные, пунктирные)
% Луч под углом +beta
theta1 = pi - beta_rad;     % Угол от положительной вещественной оси
theta2 = pi + beta_rad;     % Угол для отрицательного луча

% Длины лучей для полного отображения до границ графика
r_max = sqrt((x_min)^2 + y_max^2); % Достаточно большая длина

% Верхний луч (пунктир)
x_ray1 = [0, r_max * cos(theta1)];
y_ray1 = [0, r_max * sin(theta1)];
plot(x_ray1, y_ray1, 'k--', 'LineWidth', 1, 'DisplayName', sprintf('β = ±%.1f°', beta_deg));

% Нижний луч (пунктир)
x_ray2 = [0, r_max * cos(theta2)];
y_ray2 = [0, r_max * sin(theta2)];
plot(x_ray2, y_ray2, 'k--', 'LineWidth', 1, 'HandleVisibility', 'off');

%% 2. Отрисовка вертикальной линии (пунктир)
plot([sigma_min, sigma_min], [-y_max, y_max], 'k--', 'LineWidth', 1, ...
    'DisplayName', sprintf('Re(s) = %.3f', sigma_min));

%% 3. Определение и заливка допустимой области
% Находим точки пересечения лучей с вертикальной линией x = sigma_min
% Для верхнего луча (theta1)
y1 = sigma_min * tan(theta1);
% Для нижнего луча (theta2)
y2 = sigma_min * tan(theta2);

% Определяем точки для заливки
% Область ограничена: слева - границей графика, справа - вертикальной линией,
% сверху и снизу - лучами
x_fill = [sigma_min, x_min, x_min, sigma_min];  % Замкнутый прямоугольник
y_fill_top = [y1, x_min*tan(theta1), x_min*tan(theta1), y1]; % Верхняя граница по лучу
y_fill_bottom = [y2, x_min*tan(theta2), x_min*tan(theta2), y2]; % Нижняя граница по лучу

% Создаем полигон для заливки
% Используем patch для большей гибкости
patch('XData', [sigma_min, x_min, x_min, sigma_min], ...
      'YData', [y1, x_min*tan(theta1), x_min*tan(theta2), y2], ...
      'FaceColor', 'b', 'FaceAlpha', 0.2, 'EdgeColor', 'none', ...
      'DisplayName', 'Допустимая область');

%% 3 3/4. Добавление контрольных точек
% Параметры для точек
sigma_point = -7.5;          % Целая часть -7.5
beta_point_deg = 38;         % Угол 38 градусов
beta_point_rad = deg2rad(beta_point_deg);

% Вычисляем мнимые части для обеих точек (верхняя и нижняя)
omega_point_pos = abs(sigma_point) * tan(beta_point_rad);  % Положительная мнимая часть
omega_point_neg = -omega_point_pos;                       % Отрицательная мнимая часть

% Точка с положительной мнимой частью
plot(sigma_point, omega_point_pos, 'bx', 'MarkerSize', 14, 'LineWidth', 2, ...
    'DisplayName', sprintf('Точки Re=%.1f, β=%d°', sigma_point, beta_point_deg));

% Точка с отрицательной мнимой частью
plot(sigma_point, omega_point_neg, 'bx', 'MarkerSize', 14, 'LineWidth', 2, ...
    'HandleVisibility', 'off');

%% 4. Настройка графика
% Оси
xlim([x_min x_max]);
ylim([-y_max y_max]);
xlabel('Re(s)');
ylabel('Im(s)');
% title({'Допустимая область корней на s-плоскости', ...
       % sprintf('β < %.1f°, Re(s) < %.3f', beta_deg, sigma_min)});
title('');

% Легенда
legend('Location', 'best');

% Линия мнимой оси
plot([0 0], [-y_max y_max], 'k-', 'LineWidth', 0.5, 'HandleVisibility', 'off');

% Линия действительной оси
plot([x_min x_max], [0 0], 'k-', 'LineWidth', 0.5, 'HandleVisibility', 'off');

hold off;

%% 5. Дополнительная настройка для лучшего отображения
set(gcf, 'Position', [100, 100, 800, 600]); % Размер окна
set(gca, 'FontSize', 12); % Размер шрифта осей