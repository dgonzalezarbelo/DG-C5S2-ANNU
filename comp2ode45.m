function comp2ode45(metodo)
% COMP2ODE45 Compara un método con la función ode45 de MATLAB
% Uso: comp2ode45(@meuler)
    datos
    [t1, x1] = metodo(f, intervalo, x0, N);
    tspan = linspace(intervalo(1), intervalo(2), N+1);
    [t2, x2] = ode45(f, tspan, x0);

    % Interpolar si t1 y t2 no coinciden
    if any(t1 ~= t2)
        x2 = interp1(t2, x2, t1);
        t2 = t1;
    end

    %% CASO ESCALAR
    if n == 1
        [~, m1] = size(x1);
        if m1 > 1
            puntos1 = x1(:, 1);
        else
            puntos1 = x1;
        end
        [~, m2] = size(x2);
        if m2 > 1
            puntos2 = x2(:, 1);
        else
            puntos2 = x2;
        end
        figure;
        plot(t1, puntos1, 'r', t2, puntos2, 'b--');
        legend('Método', 'Solución exacta');
        title('Comparación con la ode45 (caso escalar)');

        pause(1);

        figure;
        dif = puntos1 - puntos2;
        plot(t1, dif, 'k');
        title('Diferencia con la ode45 (caso escalar)');

        norma_inf = max(abs(dif));
        fprintf('Norma infinito de la diferencia con ode45: %.5g\n', norma_inf);

    %% CASO VECTORIAL
    elseif n == 2 || n == 3
        figure;
        for i = 1:n
            subplot(n,1,i);
            plot(t1, x1(:,i), 'r', t2, x2(:,i), 'b--');
            legend('Método', 'ode45');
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
            legend('Método', 'ode45');
            title('Trayectoria en R^2');
            axis equal;
        else
            plot3(x1(:,1), x1(:,2), x1(:,3), 'r');
            hold on;
            plot3(x2(:,1), x2(:,2), x2(:,3), 'b--');
            legend('Método', 'ode45');
            title('Trayectoria en R^3');
            grid on;
        end

        norma_inf = max(max(abs(dif)));
        fprintf('Norma infinito de la diferencia con ode45: %.5g\n', norma_inf);

    else
        error('Dimensión no soportada (solo 1D, 2D o 3D)');
    end
end
