function step_multiple(T_cell)
    % T_cell - cell-массив передаточных функций (любое количество > 2)
    
    % Проверка количества систем
    N = length(T_cell);
    if N < 2
        error('Необходимо минимум 2 передаточные функции');
    end
    
    % Получение данных о переходных процессах для всех систем
    info = cell(1, N);
    settling_times = zeros(1, N);
    
    for i = 1:N
        info{i} = stepinfo(T_cell{i});
        settling_times(i) = info{i}.SettlingTime;
    end
    
    % Определение времени моделирования на основе максимального времени переходного процесса
    % Добавляем запас 20% к максимальному времени установления
    max_settling_time = max(settling_times);
    if max_settling_time == Inf || max_settling_time == 0
        % Если время установления неопределено, используем разумное значение по умолчанию
        max_settling_time = 2;
    end
    
    sim_time = 0:0.01:(max_settling_time * 1.2);
    
    % Получение данных переходных процессов
    y_data = cell(1, N);
    t_data = cell(1, N);
    
    for i = 1:N
        [y_data{i}, t_data{i}] = step(T_cell{i}, sim_time);
    end
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % СОЗДАНИЕ ГРАФИКА
    figure('Position', [100, 100, 900, 600]);
    hold on;
    
    brush_width = 2;
    
    % Использование встроенной палитры цветов
    colors = lines(N);  % Встроенная палитра с хорошими различимыми цветами
    
    % Сортируем системы по времени переходного процесса (убывание)
    [~, order_idx] = sort(settling_times, 'descend');
    
    % Создаем маппинг для нумерации систем (чем меньше время, тем меньше номер)
    [~, sorted_by_settling_asc] = sort(settling_times, 'ascend');
    system_numbers = zeros(1, N);
    for i = 1:N
        system_numbers(sorted_by_settling_asc(i)) = i;
    end
    
    % Рисуем графики в порядке убывания времени установления
    for i = 1:N
        idx = order_idx(i);
        plot(t_data{idx}, y_data{idx}, ...
            'Color', colors(i,:), ...
            'LineWidth', brush_width, ...
            'LineStyle', '-');
    end
    
    grid on;
    hold off;
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % НАСТРОЙКА ОСЕЙ
    xlabel('t, с', 'FontSize', 16, 'FontWeight', 'bold');
    ylabel('y(t)', 'FontSize', 16, 'FontWeight', 'bold');
    title('');
    
    ax = gca;
    ax.FontSize = 14;
    ax.FontWeight = 'bold';
    ax.LineWidth = 1.5;
    
    % Определяем общие пределы по осям
    all_t = [];
    all_y = [];
    for i = 1:N
        all_t = [all_t; t_data{i}];
        all_y = [all_y; y_data{i}];
    end
    ax.XLim = [0, max(all_t)];
    ax.YLim = [0, max(all_y) * 1.1];
    
    % % Легенда с нумерацией по времени переходного процесса
    % legend_str = cell(1, N);
    % for i = 1:N
    %     idx = order_idx(i);
    %     legend_str{i} = sprintf('%d', system_numbers(idx));
    % end
    % 
    % legend(legend_str, 'FontSize', 12, 'FontWeight', 'bold', 'Location', 'northeast');
    
    % АННОТАЦИЯ С ХАРАКТЕРИСТИКАМИ ВСЕХ СИСТЕМ
    % Формируем текст в порядке построения (от наибольшего к наименьшему времени)
    text_str = '';
    for i = 1:N
        idx = order_idx(i);
        text_str = sprintf('%s  η = %.1f%%, Tпп = %.3fс\n', ...
            text_str, info{idx}.Overshoot, info{idx}.SettlingTime);
    end
    
    % Удаляем последний символ перевода строки
    if ~isempty(text_str)
        text_str = text_str(1:end-1);
    end
    
    % Аннотация в правом нижнем углу
    annotation('textbox', ...
        [0.65, 0.15, 0.21, 0.01+N*0.03], ...
        'String', text_str, ...
        'FontSize', 11, ...
        'FontWeight', 'bold', ...
        'BackgroundColor', 'white', ...
        'EdgeColor', 'black', ...
        'LineWidth', 1.5, ...
        'VerticalAlignment', 'top', ...
        'HorizontalAlignment', 'left');
end