clear; close all
load('Serie5_SinusU20.mat')
q = Lys;    % [cl/s]

% --- Startindeks og parametre ---
k0 = 216;           % Første topp av sinussignalet (avlest ved plot(q,'.'))
q  = q(k0:end);
Ts = 0.0142;        % [s] samplingstid
Tp = 1.36342;       % [s] periode (estimert fra topp-til-topp gjennomsnitt)
samples_per_periode = round(Tp / Ts);
n_perioder          = floor(length(q) / samples_per_periode);
N_bruk              = n_perioder * samples_per_periode;
q = q(1:N_bruk);
t = (0:N_bruk-1)' * Ts;

% --- Bias-fjerning ---
q = q - mean(q);
q = q + 0.08;

% --- Analytiske parametre ---
omega = 2*pi / Tp;         % = 4.6084 rad/s
U     = 28;                % [cl/s] amplitude (avlest fra signal)
Y     = U / omega;         % beregnet automatisk

% --- Numerisk integrasjon ---
V0 = Y;
V  = TrapesIntegrasjon(t, q, IC=V0);

% --- Analytisk løsning ---
y_analytisk = Y * sin(omega*t) + Y;

% --- Figur 1: Vannstrøm og volum ---
figure
subplot(2,1,1)
plot(t, q, '.')
hold on
plot(t, U*sin(omega*t + pi/2), 'r-', 'LineWidth', 1.5)
title('Vannstrøm inn og ut av ballong')
xlabel('tid [s]'), ylabel('[cl/s]'), grid on
legend('Vannstrøm \{q_k\}', ...
       sprintf('u(t) = %.1fsin(%.4ft + \\pi/2)', U, omega))

subplot(2,1,2)
plot(t, V)
hold on
plot(t, y_analytisk, 'r-', 'LineWidth', 1.5)
title('Vannvolum i ballong')
xlabel('tid [s]'), ylabel('[cl]'), grid on
legend('Vannvolum \{V_k\}', ...
       sprintf('y(t) = %.3fsin(%.4ft) + %.3f', Y, omega, Y))

% --- Figur 2: Frekvensspekter ---
figure
FrekvensSpekter(q, Ts);