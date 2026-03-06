%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Hovorka_ICU_parameters_Patient_01.m
%
% Description:  Parameter file for the Cambridge ICU blood glucose model. 
%               This parameters set considers critically ill person.
%               Original Title: cambridge_icu_parameters_Patient_01.m
%
% Author:       Carl-Friedrich Benner, Zhenting Xu
% Date:         10.2021
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Changes by:   Lorenz Michael
% Date:         10/2025

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Glucose Kinetics
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Glucose distribution volume 
icu_hovorka_par.V_G      =     0.15;        % [1/Kg]

% Weight of the Patient 
icu_hovorka_par.W       =   75;             % [kg]

% Non-insulin-dependent glucose flux 
icu_hovorka_par.F_01      =    0.0156;      % [mmol/(Kg*min)]

% Fractional transfer rate between the non-accessible and accessbile glucose compartments
icu_hovorka_par.K12      =     0.027;       % [min]

% Insulin sensitivity of disposal 
icu_hovorka_par.S_ID     =     0.0005;      % [1/min per mU/l]

% EGP extrapolated to 0-insulin concentration 
icu_hovorka_par.EGP0     =     0.0629;      % [mmol/(kg*min)]

% Insulin sensitivity of EGP 
icu_hovorka_par.S_IE     =     0.067;       % [per mUl^-1]

% Plasma insulin concentration at which the fractional transfer rate k21 achieves half of its maximun value
icu_hovorka_par.K_M_T    =     10.8;        % [mU/l]

% Enteral glucose bioavaliability
icu_hovorka_par.F_GE     =     1.53;        % [-]

% Time-to-maximum of enteral glucose insulin absorption
icu_hovorka_par.tmax_G   =     16;          % [min]

% Renal glucose threshold 
icu_hovorka_par.G_R      =    10.9;         % [mmol/l]

% Fraction to glucose clearance 
icu_hovorka_par.K_R      =    0.006;        % [1/min]

% Insulin sensitivity of distribution/transport
icu_hovorka_par.S_IT     =     0.371;       % [1/min]

% The centering basal plasma insulin concentration 
icu_hovorka_par.BIC_B   =     11.9;         % [mU/l]

% BIC(t) changed by modifier
%BIC.time = [0; 1];
%BIC.signals.values          =    [25; 25];
% BIC.time                    =    [0 ;294;392;555;1373;1569;1732;2517;2942;3203;3530;3628;4320];
% BIC.signals.values          =    [44;51.5;42;42;16;17;25;27.5;35;29;43;37;36] ;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Insulin Kinetics
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Insulin distribution volume 
icu_hovorka_par.V_I      =    0.14;         % [1/kg]

% Fractional elimination rate extrapolated to 0-insulin concentration 
icu_hovorka_par.K_e      =     0.15;        % [1/min]

% Plasma insulin concentration at which the fractional  
icu_hovorka_par.K_M_I    =    385;          % [mU/l]

% Deactivation rate of remote insulin effect on glucose distribution/transport
icu_hovorka_par.Ka1      =     0.0008;      % [1/min]

% Deactivation rate of remote insulin effect on glucose disposal
icu_hovorka_par.Ka2      =     0.1501;      % [1/min]

% Deactivation rate of remote insulin effect on endogenous glucose production
icu_hovorka_par.Ka3      =     0.0329;      % [1/min]


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Endogenous Insulin Secretion Submodel
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Fraction to which endogenous insulin serection is
icu_hovorka_par.F_IE_basal  = 0.36;         % [-]

% Pre-study insulin serection
icu_hovorka_par.U_IE_basal    =   1.17;     % [mU/(Kg*min)]

% BG at which the non-insulin dependent glucose flux attains half og its maximun value 
icu_hovorka_par.K_M_N    =     1;           % [1/mmol]

% Half-time suppression of endogenous insulin secretion 
icu_hovorka_par.t_12_IE  =     144;          % [min]

% Beta-cell responsiveness 
icu_hovorka_par.M_I     =       0.027;      % [mU/Kg per mmol/l]

% icu_hovorka_par.U_IX_max = 10; % Not used