function [t,x]=mab5(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    % Inicialización con el Método de Runge-Kutta de orden 4 clásico
    for i = 2:5
        F1 = f(t(i-1), x(i-1,:))';
        F2 = f(t(i-1) + h / 2, x(i-1,:) + (h / 2) * F1)';
        F3 = f(t(i-1) + h / 2, x(i-1,:) + (h / 2) * F2)';
        F4 = f(t(i-1) + h, x(i-1,:) + h * F3)';
        x(i, :) = (x(i-1,:) + (h / 6) * (F1 + 2 * F2 + 2 * F3 + F4))';
    end

    % Resto de puntos con el Método de Adams-Bashford de 5 pasos
    for i = 6:N+1
        f1 = f(t(i-1),x(i-1,:))';
        f2 = f(t(i-2),x(i-2,:))';
        f3 = f(t(i-3),x(i-3,:))';
        f4 = f(t(i-4),x(i-4,:))';
        f5 = f(t(i-5),x(i-5,:))';
        x(i, :) = x(i-1,:) + h/720 * (1901*f1 - 2774*f2 + 2616*f3 - 1274*f4 + 251*f5);
    end
end