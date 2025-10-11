function areaRatio = machg2a(gammavec,mach)
%% Inverse of "ag2mach.m", solves for area ratio as a function of mach number and gamma.
%  Core equaitons also used in "cf.m".
    areaRatio = zeros(numel(gammavec),numel(mach));
    for i = 1:numel(gammavec)
        gamma = gammavec(i);
        for j = 1:numel(mach(1,:))
            Amach = mach(j);
            aMach1 = (2+(((gamma-1))*(Amach)^2))/(gamma+1);
            aMach2 = (gamma+1)/(2*(gamma-1));
            areaRatio(i,j) = ((1/Amach)*(aMach1)^(aMach2));
        end
    end
end