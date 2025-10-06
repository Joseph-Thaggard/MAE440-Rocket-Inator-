function coeffDrag = cd(M)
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