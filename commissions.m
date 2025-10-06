function supersonicNumber = commissions(gamma,aret)
    %% ------------------------------------------------------------------------------------------------------------
    % Supersonic Mach Number Calculator
    % Calling logic:
    % - supersonicNumber = commissions(gamma, area ratio)
    % Presumes all elements are scalars
    % ------------------------------------------------------------------------------------------------------------
    % Gamma is the specific heat ratio
    % 'aret' is the exit area over throat area 'Ae/At'
    % ------------------------------------------------------------------------------------------------------------
    % Baseline equation, as provided in class:
    % A/At = (1/M)*(((2+(gamma-1)*M^2)/gamma+1))^((gamma+1)/(2*(gamma-1)))
    % Where the only undefined variable is M, for mach number at a given point.
    % Relies on Netwon root finding methods to estimate the mach number for the given area ratio
    % This requires an initial guess, which is arbitrarily locates at (gamma+1)/2 for funsies. 
    % The initial guess must be placed at M > 1 as a subsonic solution also exists.
    % Root-finding logic is also deployed in "cf.m" code.
    % ------------------------------------------------------------------------------------------------------------
    %% Start code
    Amach = (gamma+1)/2; % Presume mach > 1 for some value
    iter = 0;
    stop = 1E-6;
    err = 1.1*(stop);
    while err > stop & iter < 100
        iter = iter + 1;
        aMach1 = (2+(((gamma-1))*(Amach)^2))/(gamma+1);
        aMach2 = (gamma+1)/(2*(gamma-1));
        AreaOld = Amach;
        AreaMach = ((1/Amach)*(aMach1)^(aMach2)) - aret;
        funcC = 1/(aMach1);
        funcD = 1/(Amach^2);
        dMach = ((aMach1)^aMach2)*(funcC - funcD); % Derivative of Mach Number used for error analysis
        Amach = Amach - AreaMach/dMach;
        err = abs((Amach - AreaOld)/Amach) * 100; % Computes Error
    end
    supersonicNumber = Amach;
end