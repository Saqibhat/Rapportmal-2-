load('Serie3_PosNegSprang.mat')
whos  % <-- legg til denne midlertidig, sjekk variabelnavnene i Command Wind% Fylling og drikking av et vannglass
clear; close all
load('Serie3_PosNegSprang.mat')

% Vask signalet slik at de første målingene er 0
q = Lys - Lys(1);

% Beregn volum med TrapesIntegrasjon fra MineFunksjoner
V = TrapesIntegrasjon(t, q);

% --- Plot ---
subplot(2,1,1)
plot(t, q, 'b')
hold on

% Fyll areal mellom t0 og t1
t0 = 1.87165;
t1 = 5.1867;
idx = (t >= t0) & (t <= t1);
area(t(idx), q(idx), 'FaceColor', 'r', 'FaceAlpha', 0.5)
hold off

legend('Vannstr{\o}m $\{q_k\}$', 'Areal', 'Interpreter', 'latex')
title('P{\aa}fylling av og drikking fra et vannglass')
ylabel('[cl/s]')
grid

subplot(2,1,2)
plot(t, V)
legend('Vannvolum $\{V_k\}$', 'Interpreter', 'latex')
title('Vannvolum i glasset')
xlabel('tid [s]')
ylabel('[cl]')
grid