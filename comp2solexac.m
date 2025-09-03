function comp2solexac(metodo)
    datos
    [t1, x1] = metodo(f, intervalo, x0, N);
    t2 = t1;
    x2 = solexac(t2);

    %% CASO ESCALAR
    if n == 1
        [~, m] = size(x1);
        if m > 1
            puntos = x1(:, 1);
        else
            puntos = x1;
        end
        figure;
        plot(t1, puntos, 'r', t2, x2, 'b--');
        legend('Método', 'Solución exacta');
        title('Comparación con la solución exacta (caso escalar)');

        pause(1);

        figure;
        dif = puntos - x2;
        plot(t1, dif, 'k');
        title('Diferencia con la solución exacta (caso escalar)');

        norma_inf = max(abs(dif));
        fprintf('Norma infinito de la diferencia con la solución exacta: %.5g\n', norma_inf);

    %% CASO VECTORIAL
    elseif n == 2 || n == 3
        figure;
        for i = 1:n
            subplot(n,1,i);
            plot(t1, x1(:,i), 'r', t2, x2(:,i), 'b--');
            legend('Método', 'Solución exacta');
            title(sprintf('Componente %d', i));
        end

        pause(1);

        figure;
        dif = x1 - x2;
        for i = 1:n
            subplot(n,1,i);
            plot(t1, dif(:,i), 'k');
            title(sprintf('Diferencia componente %d', i));
        end

        pause(1);

        figure;
        if n == 2
            plot(x1(:,1), x1(:,2), 'r', x2(:,1), x2(:,2), 'b--');
            legend('Método', 'Solución exacta');
            title('Trayectoria en R^2');
            axis equal;
        else
            plot3(x1(:,1), x1(:,2), x1(:,3), 'r');
            hold on;
            plot3(x2(:,1), x2(:,2), x2(:,3), 'b--');
            legend('Método', 'Solución exacta');
            title('Trayectoria en R^3');
            grid on;
        end

        norma_inf = max(max(abs(dif)));
        fprintf('Norma infinito de la diferencia con la solución exacta: %.5g\n', norma_inf);

    else
        error('Dimensión no soportada (solo 1D, 2D o 3D)');
    end
end
