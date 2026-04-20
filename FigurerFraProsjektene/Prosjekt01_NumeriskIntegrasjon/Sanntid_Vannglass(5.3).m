%+++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
    %             CONDITIONS, CALCULATIONS AND SET MOTOR POWER

    if toc(duration) > 19
        JoyMainSwitch = 1;
    end

    q(k) = Lys(k);
    q(k) = q(k) - Lys(1);

    if k==1
        tidspunkt = [0, 2, 10];
        RefVolum  = [0, 20, 0];
        V(1) = 0;
        r(1) = 0;
    else
        Ts   = t(k) - t(k-1);
        V(k) = V(k-1) + (Ts/2) * (q(k-1) + q(k));
        r(k) = interp1(tidspunkt, RefVolum, t(k), 'previous', 'extrap');
    end
    %--------------------------------------------------------------