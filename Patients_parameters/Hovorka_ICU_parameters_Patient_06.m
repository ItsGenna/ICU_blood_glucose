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
icu_hovorka_par.V_G      =     0.16;        % [1/Kg]

%Gewichte von der Patient 
icu_hovorka_par.W       =   75;             % [kg]

% Non-insulin-dependent glucose flux 
icu_hovorka_par.F_01      =    0.0121;      % [mmol/(Kg*min)]

% Fractional transfer rate between the non-accessible and accessbile glucose compartments
icu_hovorka_par.K12      =     0.042;       % [min]

% Insulin sensitivity of disposal 
icu_hovorka_par.S_ID     =     0.0005;      % [1/min per mU/l]

% EGP extrapolated to 0-insulin concentration 
icu_hovorka_par.EGP0     =     0.0176;      % [mmol/(kg*min)]

% Insulin sensitivity of EGP 
icu_hovorka_par.S_IE     =     0.025;       % [per mUl^-1]

% Plasma insulin concentration at which the fractional transfer rate k21 achieves half of its maximun value
icu_hovorka_par.K_M_T    =     13.9;        % [mU/l]

% Enteral glucose bioavaliability
icu_hovorka_par.F_GE     =     1.58;        % [-]

% Time-to-maximum of enteral glucose insulin absorption
icu_hovorka_par.tmax_G   =     154;          % [min]

% Renal glucose threshold 
icu_hovorka_par.G_R      =    9.0;         % [mmol/l]

% Fraction to glucose clearance 
icu_hovorka_par.K_R      =    0.009;        % [1/min]

% Insulin sensitivity of distribution/transport
icu_hovorka_par.S_IT     =     0.151;       % [1/min]

% The centering basal plasma insulin concentration 
icu_hovorka_par.BIC_B   =     8.0;         % [mU/l]

% BIC(t) changed by modifier
%BIC.time = [0; 1];
%BIC.signals.values          =    [25; 25];
% BIC.time                    =    [0 ;294;392;555;1373;1569;1732;2517;2942;3203;3530;3628;4320];
% BIC.signals.values          =    [44;51.5;42;42;16;17;25;27.5;35;29;43;37;36] ;


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Insulin Kinetics
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Insulin distribution volume 
icu_hovorka_par.V_I      =    0.11;         % [1/kg]

% Fractional elimination rate extrapolated to 0-insulin concentration 
icu_hovorka_par.K_e      =     0.15;        % [1/min]

% Plasma insulin concentration at which the fractional  
icu_hovorka_par.K_M_I    =    483;          % [mU/l]

% Deactivation rate of remote insulin effect on glucose distribution/transport
icu_hovorka_par.Ka1      =     0.0020;      % [1/min]

% Deactivation rate of remote insulin effect on glucose disposal
icu_hovorka_par.Ka2      =     0.0812;      % [1/min]

% Deactivation rate of remote insulin effect on endogenous glucose production
icu_hovorka_par.Ka3      =     0.0283;      % [1/min]


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Endogenous Insulin Secretion Submodel
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Fraction to which endogenous insulin serection is
icu_hovorka_par.F_IE_basal  = 0.15;         % [-]

% Pre-study insulin serection
icu_hovorka_par.U_IE_basal    =   0.51;     % [mU/(Kg*min)]

% BG at which the non-insulin dependent glucose flux attains half og its maximun value 
icu_hovorka_par.K_M_N    =     1;           % [1/mmol]

% Half-time suppression of endogenous insulin secretion 
icu_hovorka_par.t_12_IE  =     153;          % [min]

% Beta-cell responsiveness 
icu_hovorka_par.M_I     =       0.761;      % [mU/Kg per mmol/l]

% icu_hovorka_par.U_IX_max = 10; % Not used
