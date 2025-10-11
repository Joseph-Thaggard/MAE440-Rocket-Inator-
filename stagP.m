function p0 = stagP(g,M)
%% May also be named "stagP", "P/Po", "P/Pc" or any other term representing stagnation terms
% Relies solely on isentopic flow terms.
    p0 = zeros(numel(g),numel(M));
    for i = 1:numel(g)
        for k = 1:numel(M(1,:))
            m = M(k);
            p0(i,k) = (1+((g(i) - 1)/2)*(m^2))^(-(g(i)/(g(i)-1)));
        end
    end
end