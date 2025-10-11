function t0 = stagT(g,M)
%% May also be named "stagT", "T/To", "T/Tc" or any other term representing stagnation terms
% Relies solely on isentopic flow terms.
    t0 = zeros(numel(g),numel(M));
    for i = 1:numel(g)
        for k = 1:numel(M(1,:))
            t0(i,k) = (1+((g(i) - 1)/ 2)*(M(k)^2))^-1;
        end
    end
end