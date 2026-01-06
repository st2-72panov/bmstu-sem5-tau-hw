function step_multiple(T1, T2, T3)
    
    sim_time = 0:0.01:2;
    
    % Получение данных переходного процесса для всех систем с одинаковым временем
    [y1, t1] = step(T1, sim_time);
    [y2, t2] = step(T2, sim_time);
    [y3, t3] = step(T3, sim_time);
    
    info1 = stepinfo(T1);
    info2 = stepinfo(T2);
    info3 = stepinfo(T3);
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    figure('Position', [100, 100, 900, 600]);
    hold on;
    
    brush_width = 2.5;
    
    % Графики с разными стилями линий и оттенками синего
    plot(t1, y1, 'b:', 'LineWidth', brush_width);
    plot(t3, y2, 'Color', [0.2 0.4 0.9], 'LineStyle', ':', 'LineWidth', brush_width);
    plot(t2, y3, 'Color', [0.4 0.6 0.8], 'LineStyle', ':', 'LineWidth', brush_width);
    
    grid on;
    hold off;
    
    %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    % Настройка осей с увеличенными шрифтами
    xlabel('t, с', 'FontSize', 16, 'FontWeight', 'bold');
    ylabel('y(t)', 'FontSize', 16, 'FontWeight', 'bold');
    title('', 'FontSize', 18, 'FontWeight', 'bold');
    
    % Увеличение шрифта у чисел на осях
    ax = gca;
    ax.FontSize = 14;
    ax.FontWeight = 'bold';
    ax.LineWidth = 1.5;
    
    % Определяем общие пределы по осям
    all_t = [t1; t2; t3];
    all_y = [y1; y2; y3];
    ax.XLim = [0, max(all_t)];
    ax.YLim = [0, max(all_y) * 1.1];
    
    % Легенда в правом верхнем углу (исправление проблемы с расположением)
    legend('1', '2', '3', ...
           'FontSize', 12, 'FontWeight', 'bold', 'Location', 'northeast');
    
    % Единая аннотация с характеристиками всех трех систем
    text_str = sprintf(['1) η = %.1f%%, Tпп = %.3f с\n' ...
                       '2) η = %.1f%%, Tпп = %.3f с\n' ...
                       '3) η = %.1f%%, Tпп = %.3f с'], ...
                       info1.Overshoot, info1.SettlingTime, ...
                       info2.Overshoot, info2.SettlingTime, ...
                       info3.Overshoot, info3.SettlingTime);
    
    % Аннотация остается в правом нижнем углу (не изменяем расположение)
    annotation('textbox', ...
               [0.2, 0.15, 0.26, 0.13], ... % [x, y, width, height] в нормализованных координатах
               'String', text_str, ...
               'FontSize', 13, ...
               'FontWeight', 'bold', ...
               'BackgroundColor', 'white', ...
               'EdgeColor', 'black', ...
               'LineWidth', 1.5, ...
               'VerticalAlignment', 'middle', ...
               'HorizontalAlignment', 'left');
end