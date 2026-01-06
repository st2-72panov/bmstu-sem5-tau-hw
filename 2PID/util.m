clear; clc; close all;

syms s K_p T_i T_d

CP = (s^4 + 5*s^3 - 6*s^2)  +  (K_p/T_i + K_p*s + K_p*T_d*s^2)*(s^2 + 6*s + 8);
CP = collect(CP, s)

