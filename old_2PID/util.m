clear; clc; close all;

syms s K n1 n2

sys_num = conv([1 2], [1 4]);    % (s+2)(s+4) = s^2 + 6s + 8
sys_den = conv([1 0], conv([1 -1], [1 6]));  % s(s-1)(s+6) = s^3 + 5s^2 - 6s

expand((s^3 + 5*s^2 - 6*s)*s  +  K*(s + n1)*(s + n2)*(s^2 + 6*s + 8))