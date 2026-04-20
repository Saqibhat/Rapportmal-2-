function yf = LavpassFilter(y, Ts, tau, y0)
% LavpassFilter - Første ordens lavpassfilter
% Input:
%   y   - råsignal {T_k}
%   Ts  - samplingstid [s]
%   tau - tidskonstant [s]
%   y0  - initialverdi
% Output:
%   yf  - filtrert signal {T_f,k}

N = length(y);
yf = zeros(1, N);
alpha = tau / (tau + Ts);
yf(1) = y0;

for k = 2:N
    yf(k) = alpha * yf(k-1) + (1 - alpha) * y(k);
end

end
