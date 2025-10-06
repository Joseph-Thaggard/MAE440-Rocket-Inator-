function coeffForce = cf(gamma,aret,popa)
    %% ------------------------------------------------------------------------------------------------------------
    % Coefficient of Force calculator
    % Calling logic:
    % - coefficientForce = cf(gamma, area ratio, chamber pressure / ambient pressure)
    % Presumes all elements are scalars
    % ------------------------------------------------------------------------------------------------------------
    % Gamma is the specific heat ratio
    % 'aret' is the exit area over throat area 'Ae/At'
    % 'popa' is chamber pressure over ambient pressure
    % ------------------------------------------------------------------------------------------------------------
    % Baseline equation:
    % cf = F/As*p0, with F = force, As = area where flow is M = 1, p0 = stagnation pressure 
    % However, note the definition of force:
    % F = mdt*ve + (pe-pa)Ae as the general equation for rocket thrust
    % We can expand the cf definition to the following terms
    % cf = (√((2g^2)/g-1)((2/g+1)^(g+1/g-1))*(1-(pe/po)^(g-1/g)))+(pe/po-pa/po)*Ae/A*
    % Which includes terms for exit pressure, stagnation pressure, ambient pressure, exit area ratio, gamma
    % Code "cf.m" calculates stagnation pressure ratio.
    % Provided:
    % - gamma
    % - Ae/A*
    % - po/pa = 1/(pa/po)
    % Find:
    % - pe/po
    % Method:
    % - Relies on newton root-finding for mach value, copied from provided EXCEL code
    % - Finds mach number for a particular area ratio location
    % ------------------------------------------------------------------------------------------------------------

    %% Start code
    coeffForce = 0;
    papo = 1/popa;
    Amach = (gamma+1)/2; % Presume mach > 1 for some value
    pepo = 0;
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
    pepo = (1+((gamma-1)/2)*Amach^2)^((-gamma/(gamma-1)));
    cf1 = ((2*(gamma^2))/(gamma-1))*((2/(gamma+1))^((gamma+1)/(gamma-1)));
    cf2 = 1 - (pepo)^((gamma-1)/gamma);
    cf3 = (cf1*cf2)^0.5;
    coeffForce = cf3 + (pepo-papo)*aret;
end

