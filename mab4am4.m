function [t,x]=mab4am4(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    fs = zeros(N+1,n);
    fs(1,:) = f(t(1),x(1,:));

    % Inicialización con el Método de Runge-Kutta de orden 4
    for i = 2:4
        F1 = f(t(i-1), x(i-1,:))';
        F2 = f(t(i-1) + h / 2, x(i-1,:) + (h / 2) * F1)';
        F3 = f(t(i-1) + h / 2, x(i-1,:) + (h / 2) * F2)';
        F4 = f(t(i-1) + h, x(i-1,:) + h * F3)';
        x(i, :) = (x(i-1,:) + (h / 6) * (F1 + 2 * F2 + 2 * F3 + F4))';
    end

    % PECE
    for i = 5:N+1
        % Predicción -> Adams-Bashford de 4 pasos
        f1 = f(t(i-1),x(i-1,:))';
        f2 = f(t(i-2),x(i-2,:))';
        f3 = f(t(i-3),x(i-3,:))';
        f4 = f(t(i-4),x(i-4,:))';
        x_pred = x(i-1,:) + h/24 * (55*f1 -49*f2 + 37*f3 - 9*f4);
        f_pred = f(t(i),x_pred)';

        % Corrección -> Adams-Moulton de 4 pasos
        x(i,:) = x(i-1,:) + h/720 * (251*f_pred + 646*fs(i-1,:) - 264*fs(i-2,:) + 106*fs(i-3,:) - 19*fs(i-4,:));
        fs(i,:) = f(t(i),x(i,:));
    end
end