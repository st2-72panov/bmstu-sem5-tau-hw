% 1. Задаем передаточную функцию разомкнутой системы
num_sys = conv([1 2], [1 4]);
den_sys = conv([1 0], conv([1 -1], [1 6]));
W = tf(num_sys, den_sys);

re = 4;
im = 3;
num_reg = conv([1 re], [1 re]) + [0 0 im^2];
den_reg = conv([1 4], [1 2]);

K = 20;
W_reg = tf(K * num_reg, den_reg);

T_open = W*W_reg;
T_closed = feedback(T_open, 1);

% render_godograph(T_open)
plot_single(T_closed)
plot_sensetivity(T_open)