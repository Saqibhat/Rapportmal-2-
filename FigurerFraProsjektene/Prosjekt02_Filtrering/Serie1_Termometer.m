% Måling av temperatur med termometer
clear; close all
load('Serie1_Sprang.mat')
T = Lys;   % temperatur {T_k} [°C]
Ts = mean(diff(t));

% Avleste verdier
T0  = 7;     % starttemperatur [°C]
Tss = 57;    % sluttverdi [°C]
tau = 0.2;   % tidskonstant [s]

% Filtrer
Tf = LavpassFilter(T, Ts, tau, T0);

% 63.2%-nivå
T_tau = T0 + 0.632*(Tss - T0);

% Plot: zoom på overgang med τ avlest
figure
plot(t, T, 'b.', 'DisplayName', 'Måling \{T_k\}')
hold on
plot(t, Tf, 'r-', 'LineWidth', 2, 'DisplayName', ...
    sprintf('Filtrert \\{T_{f,k}\\}, \\tau=%.1f s', tau))
yline(T_tau, 'g--', 'LineWidth', 1.5, 'DisplayName', ...
    sprintf('63.2%% = %.1f ^{\\circ}C', T_tau))
xlim([2 5])
title('Sprangrespons – gammeldags termometer')
xlabel('tid [s]'), ylabel('T_k [°{\circ}C]')
legend, grid on