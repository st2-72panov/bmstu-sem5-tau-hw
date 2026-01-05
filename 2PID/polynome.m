format long

%%
zeta = 0.788;
T = 0.1051;

m = [T^2, 2*T*zeta, 1];
den = conv(m, m);

K_d = den(1) - 1;
K_i = 1/8 * den(5);
K_p = 1/8 * (den(4) - 6*K_i);


%%
format default