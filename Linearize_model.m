function [A, B, C, D] = Linearize_model(icu_par, Q1, Q2, I, x1, x2, x3)
% This function returns the state-space matrices A, B, C and D of the
% ICU_Hovorka model at the desired operating condition

% Parameters
F_01 = icu_par.F_01;
K_M_N = icu_par.K_M_N;
V_G = icu_par.V_G;
S_I_mod = icu_par.BIC_B / icu_par.BIC_B;
S_IT = icu_par.S_IT;
K_M_T = icu_par.K_M_T;
K12 = icu_par.K12;
EGP0 = icu_par.EGP0;
S_IE = icu_par.S_IE;
S_ID = icu_par.S_ID;
M_I = icu_par.M_I;
V_I = icu_par.V_I;
K_e = icu_par.K_e;
K_M_I = icu_par.K_M_I;
Ka1 = icu_par.Ka1;
Ka2 = icu_par.Ka2;
Ka3 = icu_par.Ka3;
W = icu_par.W;

A_fun = @(Q1, Q2, I, x1, x2, x3) [-F_01*K_M_N*V_G/(Q1+V_G*K_M_N)^2 - S_I_mod*S_IT*x1/(x1+K_M_T),   K12,                       0,                           -S_I_mod*S_IT*K_M_T*Q1/(x1+K_M_T)^2,    0,                 -S_I_mod*EGP0*S_IE;
                                S_I_mod*S_IT*x1/(x1+K_M_T),                                    -K12 - S_I_mod*S_ID*x2,    0,                           S_I_mod*S_IT*K_M_T*Q1/(K_M_T+x1)^2,     -S_I_mod*S_ID*Q2,    0;
                                M_I/(V_I*V_G),                                                 0,                         -K_e*K_M_I^2/(K_M_I+I)^2,    0,                                      0,                  0;
                                0,                                                             0,                         Ka1,                         -Ka1,                                   0,                  0;
                                0,                                                             0,                         Ka2,                         0,                                      -Ka2,               0;
                                0,                                                             0,                         Ka3,                         0,                                      0,                 -Ka3];
A = A_fun(Q1, Q2, I, x1, x2, x3);

B = [0,               5.551/(W*60) ;
     0,               0;
     1000/(60*W*V_I), 0;
     0,               0;
     0,               0;
     0,               0];

C = [1/V_G, 0, 0, 0, 0, 0];

D = zeros(1, 2);
end