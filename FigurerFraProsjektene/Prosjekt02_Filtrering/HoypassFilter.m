function yf = HoypassFilter(y, Ts, tau, y0)
% Første ordens høypassfilter
% yf(k) = alpha*(yf(k-1) + y(k) - y(k-1))
N = length(y);
yf = zeros(1, N);
alpha = tau / (tau + Ts);
yf(1) = y0;
for k = 2:N
    yf(k) = alpha * (yf(k-1) + y(k) - y(k-1));
end
end