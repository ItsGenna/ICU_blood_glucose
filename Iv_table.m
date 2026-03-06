function delta = Iv_table(U_prev)

    if U_prev < 3
        delta = 0.5;
    elseif U_prev < 6
        delta = 1;
    elseif U_prev < 9.5
        delta = 1.5;
    elseif U_prev < 14.5
        delta = 2;
    elseif U_prev < 19.5
        delta = 3;
    elseif U_prev < 24.5
        delta = 4;
    else
        delta = 5;
    end
    
end