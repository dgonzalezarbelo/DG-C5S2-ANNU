function [t,x]=mab4(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    % Inicialización con el Método de Runge-Kutta de orden 3
    for i = 2:4
        F1 = f(t(i-1), x(i-1,:))';
        F2 = f(t(i-1) + h / 2, x(i-1,:) + (h / 2) * F1)';
        F3 = f(t(i-1) + 3 * h / 4, x(i-1,:) + (3 * h / 4) * F2)';
        x(i, :) = (x(i-1,:) + (h / 9) * (2 * F1 + 3 * F2 + 4 * F3))';
    end

    % Resto de puntos con el Método de Adams-Bashford de 4 pasos
    for i = 5:N+1
        f1 = f(t(i-1),x(i-1,:))';
        f2 = f(t(i-2),x(i-2,:))';
        f3 = f(t(i-3),x(i-3,:))';
        f4 = f(t(i-4),x(i-4,:))';
        x(i, :) = x(i-1,:) + h/24 * (55*f1 -49*f2 + 37*f3 - 9*f4);
    end
end