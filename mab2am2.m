function [t,x]=mab2am2(f, intervalo, x0, N)
    t0 = intervalo(1);
    T = intervalo(2);
    h = (T - t0) / N;
    
    t = linspace(t0, T, N+1)';
    n = length(x0);
    
    x = zeros(N+1, n);
    x(1, :) = x0(:)';

    fs = zeros(N+1,n);
    fs(1,:) = f(t(1),x(1,:));

    % Inicialización con el Método de Euler mejorado
    for i = 2:2
        F1 = fs(i-1)';
        F2 = f(t(i), x(i-1,:) + h * F1)';
        x(i, :) = (x(i-1,:) + (h / 2) * (F1 + F2));
        fs(i,:) = f(t(i),x(i,:));
    end

    % PECE
    for i = 3:N+1
        % Predicción -> Adams-Bashford de 2 pasos
        x_pred = x(i-1, :) + h/2 * (3*fs(i-1)' - fs(i-2)');
        f_pred = f(t(i),x_pred);

        % Corrección -> Adams-Moulton de 2 pasos
        x(i,:) = x(i-1,:) + h/12 * (5*f_pred' + 8*fs(i-1)' - fs(i-2)');
        fs(i,:) = f(t(i),x(i,:));
    end
end