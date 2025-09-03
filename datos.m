% f=@(t,x) [x(2);-9*x(1)+8*sin(t)]; intervalo=[0,2*pi]; x0=[0,4]; N=1000;
% f=@funcpvi; intervalo=[0,2*pi]; x0=[0,4]; N=1000;
% k=1; m=1; f=@(t,x) [x(2);-(k/m)*x(1)]; intervalo=[0,10]; x0=[1,0]; N=1000;

% f = @(t,x) [-0.1*x(1) + 2*x(2); -2*x(1) - 0.1*x(2)];
% intervalo = [0,10];
% x0 = [0, 1];
% N = 1000;
% solexac = @(t) [exp(-0.1*t).*sin(2*t), exp(-0.1*t).*cos(2*t)];
% n = 2;

% f = @(t,x) [x(2); cos(3*t) - 2*x(1)];
% intervalo = [0,10];
% x0 = [1, 0];
% N = 1000;
% solexac = @(t) [8/7 * cos(sqrt(2) * t) - 1/7 * cos(3*t)];
% n = 2;

% m = 1; g = 9.8; T = 10; F = 1.1; L = 1; beta = 0.5;
% f = @(t,x) [x(2); 1/(m*L) * (F - 2*L*beta*x(2) - m*g*sin(x(1)))];
% intervalo = [0, T];
% x0 = [asin(1/g) - 0.000001;0.00001];
% N = 1000;
% n = 2;

mu = 50;
f = @(t,x) [-mu * (x - cos(t))];
intervalo = [0,1];
x0 = [0];
N = 24;
solexac = @(t) [(mu^2)/(1+mu^2) * (cos(t) - exp(-mu*t) + sin(t)/mu)];
n = 1;