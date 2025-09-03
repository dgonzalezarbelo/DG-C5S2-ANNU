function [t,x]=mab3am3(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    fs = zeros(N+1,n);
    fs(1,:) = f(t(1),x(1,:));

    % Inicialización con el Método de Runge-Kutta de orden 3
    for i = 2:3
        F1 = f(t(i-1), x(i-1,:))';
        F2 = f(t(i-1) + h / 2, x(i-1,:) + (h / 2) * F1)';
        F3 = f(t(i-1) + 3 * h / 4, x(i-1,:) + (3 * h / 4) * F2)';
        x(i,:) = (x(i-1,:) + (h / 9) * (2 * F1 + 3 * F2 + 4 * F3));
        fs(i,:) = f(t(i),x(i,:));
    end

    % PECE
    for i = 4:N+1
        % Predicción -> Adams-Bashford de 3 pasos
        x_pred = x(i-1,:) + h/12 * (23*f(t(i-1), x(i-1,:))' - 16*f(t(i-2), x(i-2,:))' + 5*f(t(i-3),x(i-3,:))');
        f_pred = f(t(i),x_pred)';

        % Corrección -> Adams-Moulton de 3 pasos
        x(i,:) = x(i-1,:) + h/12 * (9*f_pred + 19*fs(i-1,:) - 5*fs(i-2,:) + fs(i-3,:));
        fs(i,:) = f(t(i),x(i,:));
    end
end