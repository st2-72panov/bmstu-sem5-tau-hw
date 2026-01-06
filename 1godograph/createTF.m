function W = createTF(num_k, den_k, num_k_2, den_k_2)
% Формирование полиномов из вещественных корней
num = 1; den = 1;

for k = num_k(:)'
    num = conv(num, [1, k]);
end

for k = den_k(:)'
    den = conv(den, [1, k]);
end

% Формирование полиномов из комплексных пар
if nargin > 2 && ~isempty(num_k_2)
    for k = num_k_2'
        num = conv(num, [1, 2*k(1), k(1)^2 + k(2)^2]);
    end
end

if nargin > 3 && ~isempty(den_k_2)
    for k = den_k_2'
        den = conv(den, [1, 2*k(1), k(1)^2 + k(2)^2]);
    end
end

% Создание передаточной функции
W = tf(num, den);


end