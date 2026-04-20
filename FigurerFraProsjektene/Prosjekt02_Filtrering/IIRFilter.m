function IIRFilter(t, u, yf, tau, fc, filtertype)
% Dokumenterer filterresultat med plot
% Input:
%   t          - tidsvektor
%   u          - råsignal
%   yf         - filtrert signal
%   tau        - tidskonstant [s]
%   fc         - knekkfrekvens [Hz]
%   filtertype - 'lavpass' eller 'høypass'

figure
subplot(2,1,1)
plot(t, u, 'b.', 'DisplayName', 'Råsignal')
hold on
plot(t, yf, 'r-', 'LineWidth', 2, 'DisplayName', ...
    sprintf('Filtrert, \\tau=%.3f s, f_c=%.2f Hz', tau, fc))
title(sprintf('IIR %s-filter', filtertype))
xlabel('tid [s]')
ylabel('Amplitude')
legend, grid on

subplot(2,1,2)
Ts = mean(diff(t));
[f_u, A_u] = frekvensSpekterData(u, Ts);
[f_yf, A_yf] = frekvensSpekterData(yf, Ts);
plot(f_u, A_u, 'b-', 'DisplayName', 'Råsignal')
hold on
plot(f_yf, A_yf, 'r-', 'LineWidth', 2, 'DisplayName', 'Filtrert')
xline(fc, 'g--', 'DisplayName', sprintf('f_c = %.2f Hz', fc))
title('Frekvensspekter')
xlabel('Frekvens [Hz]')
ylabel('Amplitude')
legend, grid on
end

function [f, A] = frekvensSpekterData(y, Ts)
N = length(y);
Y = fft(y);
A = (2/N) * abs(Y(1:floor(N/2)+1));
A(1) = A(1)/2;
f = (0:floor(N/2)) / (N * Ts);
end