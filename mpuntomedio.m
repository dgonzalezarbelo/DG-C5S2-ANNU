function [t,x]=mpuntomedio(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    % Inicialización con el Método de Euler
    for i = 1:1
        x(i+1, :) = x(i, :) + h * f(t(i), x(i, :))';
    end

    % Resto de puntos con el Método del Punto Medio
    for i = 1:N-1
        x(i+2, :) = x(i, :) + 2 * h * f(t(i + 1), x(i + 1, :))';
    end
end