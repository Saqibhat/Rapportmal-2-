function [f, A] = FrekvensSpekter(y, Ts)
% Beregner amplitudespekter via FFT
N = length(y);
Y = fft(y);
A = (2/N) * abs(Y(1:floor(N/2)+1));
A(1) = A(1)/2;
f = (0:floor(N/2)) / (N * Ts);

figure
plot(f, A)
title('Frekvensspekter')
xlabel('Frekvens [Hz]')
ylabel('Amplitude')
grid on
end