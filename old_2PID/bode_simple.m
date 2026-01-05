clear; clc; close all;

% Система
sys_num = conv([1 2], [1 4]);    % (s+2)(s+4) = s^2 + 6s + 8
sys_den = conv([1 0], conv([1 -1], [1 6]));  % s(s-1)(s+6) = s^3 + 5s^2 - 6s
W = tf(sys_num, sys_den);
% Регулятор
% W_reg = 1;
% K = 0.01;
% T = 10;
% ksi = 5;
% num = [T^2 2*ksi*T 1];
% den = [1 0];
K = 10;
K_i = 1;
K_d = 1;
W_reg = tf(K, 1) + tf([K_d 0], 1) + tf(K_i, [1 0]);
% Итог
T_open = W*W_reg;

margin(T_open);

