close all

num_k = [2, 4];
den_k = [-1, 0, 6];
W = createTF(num_k, den_k);

num_k = 1;
den_k = [2 4];
num_k_2 = [4 3];

K = 20;
W_reg = tf(K * num_reg, den_reg);


T_open = W*W_reg;
T_closed = feedback(T_open, 1);

render_godograph(T_open)
plot_single(T_closed)
% plot_sensetivity(T_open)