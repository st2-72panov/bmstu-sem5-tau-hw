% 1. Задаем передаточную функцию разомкнутой системы
% Система без регулятора
num = conv([1 2], [1 4]);    % (s+2)(s+4) = s^2 + 6s + 8
% den = conv([1 0], conv([1 -1], [1 6]));  % s(s-1)(s+6) = s^3 + 5s^2 - 6s
den = conv([1 0], [1 6]);  % s(s-1)(s+6) = s^3 + 5s^2 - 6s

% Система с регулятором
% num = conv([1 2], [1 4]);      % (s+2)(s+4) = s^2 + 6s + 8
% den = conv([1 6], [1 2 2.94]); % (s+6)(s^2 + 2s + 2.94)

% 2. Создаем передаточную функцию
W = tf(num, den)

% 3. Построение корневого годографа
figure;
rlocus(W);
grid on;
title('');
xlabel('Реальная ось');
ylabel('Мнимая ось');

% 4. Добавляем информацию о полюсах и нулях разомкнутой системы
hold on;
poles = pole(W);
zeros = zero(W);
plot(real(poles), imag(poles), 'rx', 'MarkerSize', 10, 'LineWidth', 2);
plot(real(zeros), imag(zeros), 'bo', 'MarkerSize', 10, 'LineWidth', 2);
hold off;