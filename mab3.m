function [t,x]=mab3(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    % Inicialización con el Método de Euler mejorado
    for i = 2:3
        F1 = f(t(i-1), x(i-1,:))';
        F2 = f(t(i), x(i-1,:) + h * F1)';
        x(i, :) = (x(i-1,:) + (h / 2) * (F1 + F2))';
    end

    % Resto de puntos con el Método de Adams-Bashford de 3 pasos
    for i = 4:N+1
        x(i,:) = x(i-1,:) + h/12 * (23*f(t(i-1), x(i-1,:))' - 16*f(t(i-2), x(i-2,:))' +5*f(t(i-3),x(i-3,:))');
    end
end