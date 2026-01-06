close all

p = 30;

N = 6;
T_open = cell(1, N);
T_closed = cell(1, N);
for i = 1:N
    W = createTF( ...
        'num_k', [-2, -4], ...
        'den_k', [+1, 0, -6], ...
        'p', p);

    W_reg = createTF( ...
        'num_k_2', [-4 3], ...
        'den_k', [-2, -4], ...
        'K', 20, ...
        'p', p);
    
    T_open{i} = W_reg * W;
    T_closed{i} = feedback(T_open{i}, 1);
end

render_godograph(T_open{1})
step_multiple(T_closed)