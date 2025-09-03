function [t,x]=mab2(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    % Inicialización con el Método de Euler
    for i = 2:2
        x(i, :) = x(i - 1, :) + h * f(t(i - 1), x(i - 1, :))';
    end

    % Resto de puntos con el Método de Adams-Bashford de 2 pasos
    for i = 3:N+1
        x(i, :) = x(i-1, :) + h / 2 * (3*f(t(i-1),x(i-1,:))' - f(t(i-2),x(i-2,:))');
    end
end