% Filtrering av pixelstripe fra bilde av Lena
clear; close all
load('Serie2_Bilde.mat')
u = Lys;   % intensitetsprofilen {u_k}
N  = length(u);
Ts = 1;
t  = (0:N-1) * Ts;
u0 = u(1);
% Valgt tidskonstant
tau = 24;   % piksler

% === ALTERNATIV 1: Ett lavpassfilter med tau ===
uf1 = LavpassFilter(u, Ts, tau, u0);

% === ALTERNATIV 2: Tre filtre i serie, hver med tau/3 ===
uf2a = LavpassFilter(u,    Ts, tau/3, u0);
uf2b = LavpassFilter(uf2a, Ts, tau/3, uf2a(1));
uf2c = LavpassFilter(uf2b, Ts, tau/3, uf2b(1));

% Plot 1: Hele profilen
figure
plot(t, u,    'b-',  'DisplayName', 'R\aa signal $\{u_k\}$')
hold on
plot(t, uf1,  'r-',  'LineWidth', 2, 'DisplayName', ...
    sprintf('1 filter $\\{u_{f,k}\\}$, $\\tau$=%d', tau))
plot(t, uf2c, 'g-',  'LineWidth', 2, 'DisplayName', ...
    sprintf('3 filtre i serie $\\{u_{f,k}\\}$, $\\tau/3$=%d', round(tau/3)))
title('Filtrering av intensitetsprofil')
xlabel('Piksel'), ylabel('Gråtone')
legend('Interpreter','latex'), grid on

% Plot 2: Zoom på første kant
figure
plot(t, u,    'b-',  'DisplayName', 'R\aa signal $\{u_k\}$')
hold on
plot(t, uf1,  'r-',  'LineWidth', 2, 'DisplayName', ...
    sprintf('1 filter $\\{u_{f,k}\\}$, $\\tau$=%d', tau))
plot(t, uf2c, 'g-',  'LineWidth', 2, 'DisplayName', ...
    sprintf('3 filtre i serie $\\{u_{f,k}\\}$, $\\tau/3$=%d', round(tau/3)))
xlim([200 700])
title('Zoom - første kant')
xlabel('Piksel'), ylabel('Gråtone')
legend('Interpreter','latex'), grid on