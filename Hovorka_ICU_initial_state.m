%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Hovorka_ICU_initial_state.m
%
% Description:  Set steady state set point. Integrator start values 
%               are determined accordingly.
%               Original Title: cambridge_icu_initial_state.m
% Author:       Carl-Friedrich Benner, Zhenting Xu
% Date:         04/2023
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Changes by:   Lorenz Michael
% Date:         10/2025

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Integrator Initial Values (Werte Steady State Healthy)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Glucose in accessible compartment
icu_Hovorka_x0.Q1_0    =  1.52;    % [mmol/kg]

% Glucose in non-accessible compartment
icu_Hovorka_x0.Q2_0    =   0.5;     % [mmol/kg]

% Plasma insulin
icu_Hovorka_x0.I_0     =   10;      % [mU/L] 22

% Insulin action submodel
icu_Hovorka_x0.X1_0  =   icu_Hovorka_x0.I_0;  
icu_Hovorka_x0.X2_0  =   icu_Hovorka_x0.I_0;
icu_Hovorka_x0.X3_0  =   icu_Hovorka_x0.I_0;

% Absorption of enteral glucose 
icu_Hovorka_x0.A1_0  = 0;           % [g]
icu_Hovorka_x0.A2_0  = 0;           % [g]


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%% Integrator Initial Values (Find Operation Point, Case Input Known)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% model = 'Hovorka_ICU_model';
% %model = 'cambridge_icu_model_R2020b';
% 
% % Define Object
% opspec        = operspec(model);
% 
% % Define Options
% options = findopOptions;
% options.OptimizerType = 'graddescent-proj'; % graddescent for 0-derivatives (steady state) while ensuring consistency of initial states
% options.DisplayReport = 'off';
% options.ConstraintType.dx = 'soft';
% 
% % Define Input Values (u_ex; D; PN; BIC)
% set(opspec.Inputs(1), 'Known', 1, 'u', 0.5);   
% set(opspec.Inputs(2), 'Known', 1, 'u', 0);
% set(opspec.Inputs(3), 'Known', 1, 'u', 0);
% set(opspec.Inputs(4), 'Known', 1, 'u', 14.2);
% 
% % Define State (I; Q; P1; P2; BG)
% set(opspec.States, 'Known', 0, 'SteadyState', 1);
% 
% % Define Time for Evaluation
% opspec.Time = 1e6;
% 
% % Find Operation Point
% [op_point, op_report] = findop(model,opspec);
% 
% % Set initial Condition
% icu_Hovorka_x0.Q1_0 = op_point.States(find(contains({op_point.States.StateName},'Q1'))).x;
% icu_Hovorka_x0.Q2_0 = op_point.States(find(contains({op_point.States.StateName},'Q2'))).x;
% icu_Hovorka_x0.I_0   = op_point.States(find(contains({op_point.States.StateName},'I'))).x;
% 
% icu_Hovorka_x0.X1_0 = op_point.States(find(contains({op_point.States.StateName},'X1'))).x;
% icu_Hovorka_x0.X2_0 = op_point.States(find(contains({op_point.States.StateName},'X2'))).x;
% icu_Hovorka_x0.X3_0 = op_point.States(find(contains({op_point.States.StateName},'X3'))).x;
% 
% icu_Hovorka_x0.A1_0 = op_point.States(find(contains({op_point.States.StateName},'A1'))).x;
% icu_Hovorka_x0.A2_0 = op_point.States(find(contains({op_point.States.StateName},'A2'))).x;