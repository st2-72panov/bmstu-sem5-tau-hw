% 1. Задаем передаточную функцию разомкнутой системы
num_sys = conv([1 2], [1 4]);
den_sys = conv([1 0], conv([1 -1], [1 6]));
W = tf(num_sys, den_sys);

num_sys = conv([1 2], [1 4]);
den_sys = conv([1 0], conv([1 -1], [1 6]));
K = tf(num_sys, den_sys);

T_open = 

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