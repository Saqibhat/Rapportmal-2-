% Pumpe vann (med luftbobler) inn og ut av ballong
clear; close all
load('Serie6_SinusStoy_u20 .mat')
q = Lys;   % vannstrøm {q_k} [cl/s]

% --- Kutt og vask ---
k0 = 115;
q  = q(k0:end);
t  = t(k0:end);
t  = t - t(1);
q  = q - mean(q);
q0 = q(1);
Ts = mean(diff(t));

% === 6.2.1 LAVPASSFILTRERING ===
fc_lav  = 3;
tau_lav = 1/(2*pi*fc_lav);
qf_lav  = LavpassFilter(q, Ts, tau_lav, q0);
IIRFilter(t, q, qf_lav, tau_lav, fc_lav, 'lavpass')

% === 6.2.2 HØYPASSFILTRERING ===
fc_hoy  = 3;
tau_hoy = 1/(2*pi*fc_hoy);
qf_hoy  = HoypassFilter(q, Ts, tau_hoy, q0);
IIRFilter(t, q, qf_hoy, tau_hoy, fc_hoy, 'høypass')