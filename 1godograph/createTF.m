function W = createTF(varargin)

% Обработка именованных аргументов
p = inputParser;
addParameter(p, 'num_k', []);
addParameter(p, 'den_k', []);
addParameter(p, 'num_k_2', []);
addParameter(p, 'den_k_2', []);
addParameter(p, 'K', 1);
addParameter(p, 'p', 0);
parse(p, varargin{:});
args = p.Results;

% Применение изменчивости параметров
if args.p > 0
    rng('shuffle');
    sigma = args.p / 200;
    perturb = @(x) x .* (1 + sigma * randn(size(x)));
    args.num_k = perturb(args.num_k);
    args.den_k = perturb(args.den_k);
    args.num_k_2 = perturb(args.num_k_2);
    args.den_k_2 = perturb(args.den_k_2);
    args.K = perturb(args.K);
end

% Формирование полиномов
% Первая степень
num = 1; den = 1;

for k = args.num_k(:)'
    num = conv(num, [1, -k]);
end

for k = args.den_k(:)'
    den = conv(den, [1, -k]);
end

% Вторая степень
if ~isempty(args.num_k_2)
    for k = args.num_k_2'
        num = conv(num, [1, -2*k(1), k(1)^2 + k(2)^2]);
    end
end

if ~isempty(args.den_k_2)
    for k = args.den_k_2'
        den = conv(den, [1, -2*k(1), k(1)^2 + k(2)^2]);
    end
end

% Создание передаточной функции
num = num * args.K;

W = tf(num, den);


end