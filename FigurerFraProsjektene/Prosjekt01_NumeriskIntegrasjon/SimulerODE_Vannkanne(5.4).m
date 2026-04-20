% Konverter motorposisjon til pådrag (0-1)
u(k) = motorPosA(k)/90;
u(k) = max(min(u(k),1),0);

v(k) = motorPosB(k)/90;
v(k) = max(min(v(k),1),0);

% Samplingstid
Ts = t(k)-t(k-1);

% Volumstrømmer
q_inn(k-1) = q_max*u(k-1);
q_ut(k-1) = Kv_HV2_SI*v(k-1)*sqrt(rho*g*h(k-1));

% Differensiallikning
h_dot(k-1) = (1/A)*(q_inn(k-1) - q_ut(k-1));

% Euler integrasjon
h(k) = h(k-1) + Ts*h_dot(k-1);

% Fysiske begrensninger
if h(k) > h_max
    h(k) = h_max;
elseif h(k) < 0
    h(k) = 0;
end

% Referanse
r(k) = -0.08*cos(2*pi*0.03*t(k)) + 0.17;

% Avvik
e(k) = r(k) - h(k);

% Endringer i pådrag
delta_u(k) = u(k) - u(k-1);
delta_v(k) = v(k) - v(k-1);

% Kostfunksjon
Q = 10;
R = 1;
J(k) = J(k-1) + Q*e(k)^2 + R*(delta_u(k)^2 + delta_v(k)^2);