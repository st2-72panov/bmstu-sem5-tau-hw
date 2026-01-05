clear; clc; close all;

% Основная система
num = conv([1 2], [1 4]);    % (s+2)(s+4) = s^2 + 6s + 8
den = conv([1 0], conv([1 -1], [1 6]));  % s(s-1)(s+6) = s^3 + 5s^2 - 6s
T_open = tf(num, den);

% Элементарные звенья
H1 = tf([1 2], 1);     % s+2
H2 = tf([1 4], 1);     % s+4
H3 = tf(1, [1 0]);     % 1/s
H4 = tf(1, [1 -1]);    % 1/(s-1)
H5 = tf(1, [1 6]);     % 1/(s+6)

H_all = {H1, H2, H3, H4, H5};

% Задаем частотный диапазон (опционально, для лучшего отображения)
w = logspace(-2, 2, 1000); % от 0.01 до 100 рад/с


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
figure;

colors = [1 0 0;...      % красный
          0 0.5 0;...    % зеленый
          0 0 1;...      % синий
          1 0.5 0;...    % оранжевый
          0.5 0 0.5];    % фиолетовый
legends = {'W(s) - основная', 's+2', 's+4', '1/s', '1/(s-1)', '1/(s+6)'};


opts = bodeoptions;
opts.FreqUnits = 'rad/s';
opts.MagUnits = 'dB';
opts.PhaseUnits = 'deg';
opts.XLabel.String = 'Частота, рад/с';  % Ось X
opts.Title.String = '';
opts.Grid = 'on';

h = bodeplot(T_open, w, opts);
hold on;
grid on;

% Делаем линии основной системы жирными
lines = findobj(h, 'Type', 'line');
for i = 1:length(lines)
    if ~strcmp(get(lines(i), 'LineStyle'), 'none') % если это не маркеры
        set(lines(i), 'LineWidth', 2.5); % увеличиваем толщину
    end
end

% Добавляем пунктирные линии для каждого звена
for i = 1:length(H_all)
    [mag, phase, wout] = bode(H_all{i}, w);
    mag_db = 20*log10(squeeze(mag));
    phase_deg = squeeze(phase);
    
    % Находим оси текущего графика
    ax_bode = findobj(gcf, 'Type', 'axes');
    
    % Строим на графике АЧХ
    axes(ax_bode(2)); % Обычно это второй subplot
    hold on;
    semilogx(wout, mag_db, '--', 'LineWidth', 1.5, 'Color', colors(i,:));
    
    % Строим на графике ФЧХ
    axes(ax_bode(1)); % Обычно это первый subplot
    hold on;
    semilogx(wout, phase_deg, '--', 'LineWidth', 1.5, 'Color', colors(i,:));
end

ax_bode = findobj(gcf, 'Type', 'axes');
ylabel(ax_bode(1), 'Фаза, градусы');    % Заголовок оси Y для ФЧХ
ylabel(ax_bode(2), 'Амплитуда, дБ');   % Заголовок оси Y для АЧХ
