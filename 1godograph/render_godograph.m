function render_godograph(W)

    % 3. Построение корневого годографа
    figure;
    rlocus(W);
    grid on;
    title('');
    xlabel('Реальная ось');
    ylabel('Мнимая ось');
    
    % 4. Добавляем информацию о полюсах и нулях разомкнутой системы
    hold on;
    poles = pole(W);
    zeros = zero(W);
    plot(real(poles), imag(poles), 'rx', 'MarkerSize', 10, 'LineWidth', 2);
    plot(real(zeros), imag(zeros), 'bo', 'MarkerSize', 10, 'LineWidth', 2);
    hold off;
end