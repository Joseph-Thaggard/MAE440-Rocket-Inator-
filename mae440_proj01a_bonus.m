%% Bonus problems for Project Assignment 1. 
% Requires functions "cf.m" and "commissions.m" in path. 
% Objective to make a graph of the coefficient of force ("cf")
% - axis cf and chamber to ambient pressure ratios
% Given epsilon (notation "epi") is the Area Ratio
% Runs on vectors (huzzah!)
% Runs multiple execution layers
% - Defines cfmin function
% - Iterates on area ratio functions
% - - Runs "cf.m" and "commissions.m" seperately to store their values
% - - Plots "cf.m" values for a given pressure ratio
% - Once a single pressure ratio set is complete, it iterates to the next
% - Plots at about the same time

% Given lower bound, line of seperation:
clc
clear
cfmin = @(epsilon) ((-0.0445*log(epsilon)^2) + (0.5324*log(epsilon)) + 0.1843);


%% Declare Constants / Setup
AreaRatio = 1:0.01:100;
gamma = 1.25;
PressureRatio = [2,4,10,25,75,150,500,100,1E10];
machlog = zeros(1,numel(AreaRatio));
cfplot = zeros(1,numel(AreaRatio));
cfplotmin = zeros(1,numel(AreaRatio));

%% Plot Initialize
figure
hold on
ylim([0.6,2.0])
xlim([1,100])

%% Run Script: Area inside Pressure
for k = 1:numel(PressureRatio)
    for i = 1:numel(AreaRatio)
        machlog(i) = commissions(gamma, AreaRatio(i));
        if k == 1
            % Plot minimum once due to single input
            cfplotmin(i) = cfmin(AreaRatio(i));
        end
        % Calculate cf
        cfplot(i) = cf(gamma,AreaRatio(i),PressureRatio(k));
    end

    % Plot
    if k == 1
        plot(AreaRatio,cfplotmin)
    end
    plot(AreaRatio,cfplot)
end

%% Plot settings
set(gca,'XScale','log')
xlabel('Area Ratio, A/A*')
ylabel('Coefficient of Force, Cf')
title('Coefficient of Force vs Area Ratio, Varying Exit Pressure Ratio, Gamma = 1.25')

%% Coefficient of Drag Low Fidelity Chart
M = 0:0.01:10;

function coeffDrag = Cdrag(M)
    coeffDrag = zeros(1,numel(M));
    for p = 1:numel(M)
        if M(p) < 0.6
            coeffDrag(p) = 0.15;
        elseif M(p) < 1.2
            coeffDrag(p) = -0.12+(0.45*M(p));
        elseif M(p) < 1.8
            coeffDrag(p) = 0.76-(0.283*M(p));
        elseif M(p) < 4
            coeffDrag(p) = 0.311-(0.034*M(p));
        else 
            coeffDrag(p) = 0.175;
        end
    end
end 

Cd = Cdrag(M);
figure
plot(M,Cd)
title("Coefficient of Drag vs Mach")
ylabel("Coefficient of Drag (Cd)")
xlabel("Mach Number")
grid on
ylim([0,0.45])
xlim([0,5])
legend("Coeff Drag")