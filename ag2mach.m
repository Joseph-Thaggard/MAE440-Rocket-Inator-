function [superArray, subArray] = ag2mach(gammavec,aretvec)
    %% ------------------------------------------------------------------------------------------------------------
    % Supersonic Mach Number Calculator
    % Multivariable "commissions.m" code.
    % Calling logic:
    % - superArray = ag2mach(gamma, area ratio)
    % Can be vectors or scalars of same length
    % Only works for supersonic mach numbers
    % ------------------------------------------------------------------------------------------------------------
    % Gamma is the specific heat ratio
    % 'aret' is the exit area over throat area 'Ae/At'
    % ------------------------------------------------------------------------------------------------------------
    % Baseline equation, as provided in class:
    % A/At = (1/M)*(((2+(gamma-1)*M^2)/gamma+1))^((gamma+1)/(2*(gamma-1)))
    % Where the only undefined variable is M, for mach number at a given point.
    % Relies on Netwon root finding methods to estimate the mach number for the given area ratio
    % This requires an initial guess, which is arbitrarily locates at (gamma+1)/2 or (gamma-1)/2 for funsies. 
    % The initial guesses are placed at M > 1 and M < 1.
    % Root-finding logic is also deployed in "cf.m" code.
    % Difference from "commissions.m" is:
    % - Sized output arrays custom to input gamma and area ratio vectors
    % - Handles both supersonic and subsonic regiemes 
    % - Produces supersonic output before subsonic arrys
    % ------------------------------------------------------------------------------------------------------------
    %% Start code
    if max(gammavec) > 2
        error("Unreal gamma terms, check assignments")
    end
    superArray = zeros(numel(gammavec),numel(aretvec));
    subArray = zeros(numel(gammavec),numel(aretvec)); 
    flip = 0; % Toggle for supersonic solution and subsonic solution
    while flip <= 2
        flip = flip + 1;
        for i = 1:numel(gammavec)
            gamma = gammavec(i);
            for j = 1:numel(aretvec)
                aret = aretvec(j);
                if flip == 1
                    Amach = (gamma+1)/2; % Presume mach > 1 for some value
                end
                if flip == 2
                    Amach = (gamma-1)/2; % Presume mach < 1 for some value
                end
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
                % Assignment logic: across by area (row), down by gamma (column)
                if flip == 1
                    superArray(i,j) = Amach;
                end
                if flip == 2
                    subArray(i,j) = Amach;
                end
                
            end
        end
    end
end