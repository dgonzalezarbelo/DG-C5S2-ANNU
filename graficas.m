% Comprobamos las dimensiones de x
figure(1);
if n == 1
    [~, m1] = size(x);
    if m1 > 1
        puntos = x(:, 1);
    else
        puntos = x;
    end
    % Ecuación diferencial escalar
    plot(t, puntos, 'r', 'LineWidth', 1.5);
    title('Solución escalar');
    xlabel('t');
    ylabel('x(t)');
else
    % Sistema en R^2 o R^3
    for i = 1:n
        subplot(n, 1, i);
        color = getColor(i);
        plot(t, x(:, i), color, 'LineWidth', 1.5);
        xlabel('t');
        ylabel(['x_' num2str(i) '(t)']);
        title(['Componente ' num2str(i)]);
    end
    legendEntries = arrayfun(@(i) ['x_' num2str(i)], 1:n, 'UniformOutput', false);
    sgtitle('Componentes de la solución');
end

% Segunda figura: trayectoria
if n > 1
    figure(2);
    if n == 2
        plot(x(:,1), x(:,2), 'r', 'LineWidth', 1.5);
        xlabel('x_1');
        ylabel('x_2');
        title('Trayectoria en R^2');
    elseif n == 3
        plot3(x(:,1), x(:,2), x(:,3), 'r', 'LineWidth', 1.5);
        xlabel('x_1');
        ylabel('x_2');
        zlabel('x_3');
        title('Trayectoria en R^3');
    end
end
% --- Función auxiliar para asignar colores a componentes ---
function color = getColor(index)
    switch index
        case 1
            color = 'r'; % rojo
        case 2
            color = 'g'; % verde
        case 3
            color = 'b'; % azul
        otherwise
            color = 'k'; % negro si hay más componentes (no especificado)
    end
end