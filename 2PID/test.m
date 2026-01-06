clear; clc; close all;

%%
% num = conv([1 2], [1 4]);      % (s+2)(s+4) = s^2 + 6s + 8
% den = conv([1 6], [1 2 2.94]); % (s+6)(s^2 + 2s + 2.94)

% zeta = 0.788;
% T = 0.1051;
% m = [T^2, 2*T*zeta, 1];
% num = 1;
% den = m;

num = 1;
den = conv([1 0], conv([1 500], conv([1 400], [1 300])));
T_open = tf(num, den);
T_closed = feedback(T_open, 1); % Замкнутая система

%%
plot_single(T_closed)