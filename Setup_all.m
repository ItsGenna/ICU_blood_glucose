%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Hovorka_ICU_main.m
%
% Description:  This creates all the parameters necessary to run the
%               Simulink model Unified_model.slx
% Author:       Carl-Friedrich Benner, Zhenting Xu
% Date:         04/2023
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% New Version:  Lorenz Michael, Michele Taboni, Matteo Gennari
% Date:         01/2026

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Clear Workspace for clean start
clear
close all
clc


%% Select the type of controller
% 0: Yale, 1: DiscreteController, 2: LKF, 3: EKF
controller_type = 3;


%% Set the desired parameters to use for the controller and patient
% Set the patient and controller parameters (0 for mean patient)
patient_par_idx = 1;
controller_par_idx = 1; % Only necessary for EKF


%% Load parameters and initial states into workspace
% Patient parameters sets:
patients = ["Patients_parameters\Hovorka_ICU_parameters_Patient_01.m", "Patients_parameters\Hovorka_ICU_parameters_Patient_02.m",...
    "Patients_parameters\Hovorka_ICU_parameters_Patient_03.m", "Patients_parameters\Hovorka_ICU_parameters_Patient_04.m",...
    "Patients_parameters\Hovorka_ICU_parameters_Patient_05.m", "Patients_parameters\Hovorka_ICU_parameters_Patient_06.m"];

if controller_type == 2
    controller_par_idx=0;
end

% Controller parameters
if controller_par_idx
    run(patients(controller_par_idx));
    controller_par = icu_hovorka_par; % Load the patient parameters into the workspace
else
    run("Patients_parameters\Hovorka_ICU_parameters_Mean_Patient.m");
    controller_par = icu_hovorka_par; % Load the patient parameters into the workspace
end

clear icu_hovorka_par


% Patient parameters (don't assign to another variable because
% Hovorka_ICU_model requires the standard name)
if patient_par_idx
    run(patients(patient_par_idx));
else
    run("Patients_parameters\Hovorka_ICU_parameters_Mean_Patient.m");
end


% Initial States
run("Hovorka_ICU_initial_state.m");

%% Define controllers

if controller_type == 0 % Yale protocol
    T_s = 120;

elseif controller_type==1 % Discrete controller
    % Define the equilibrium point
    U_iv_star = 0.536;
    Q1_star = 0.8914;
    Q2_star = 0.5738;
    I_star = 11.6641;
    x1_star = I_star;
    x2_star = I_star;
    x3_star = I_star;
    G_star = Q1_star/icu_hovorka_par.V_G;

    R_mean = tf([0,0,0,-3.7161e+04,-1.2751e+04,-1.4876e+03,-72.9027,-1.7868,-0.0228],...
        [1,12.1445,58.7380,142.2841,175.5889,95.0731,11.0223,0.2854,0]);

    T_s = 1;               % Sampling time (equal to sensor sampling time)
    Ts = T_s;
    R_mean_z = c2d(R_mean, Ts, 'Tustin');
    

elseif controller_type==2 % LKF
    % Define equilibrium point
    U_iv_star = 1.40;
    D_iv_star = 15;
    Q1_star = 0.97781;
    Q2_star = 0.70351;
    I_star = 19.769;
    x1_star = I_star;
    x2_star = I_star;
    x3_star = I_star;
    A1_star = 0;
    A2_star = 0;
    G_star = Q1_star/controller_par.V_G;
    
    x_eq = [Q1_star; Q2_star; I_star; x1_star; x2_star; x3_star; A1_star; A2_star];
    
    % Linearized system
    [A, B, C, D] = Linearize_model(controller_par, Q1_star, Q2_star, I_star, x1_star, x2_star, x3_star);
    sys = ss(A, B, C, D);
    Ts = 1; % Sampling Time
    
    % Convert to discrete
    sys_discrete = c2d(sys, Ts); 


    % MPC    
    % Prediction Horizon P and control hotizon M
    P = 240/Ts;
    M = 70/Ts;
    
    % create MPC object
    mpcobj = mpc(sys_discrete, Ts, P, M, [], []);
    setEstimator(mpcobj, 'custom');
    setoutdist(mpcobj, 'remove');
    
    
    % Manipulated Variable bounds
    % U_iv
    mpcobj.MV(1).Min = 0.05 - U_iv_star;
    mpcobj.MV(1).Max = 10 - U_iv_star;
    
    % D_iv
    mpcobj.MV(2).Min = - D_iv_star;
    mpcobj.MV(2).Max = 100 - D_iv_star;
    
    
    % Weights
    mpcobj.Weights.OutputVariables = 12;
    mpcobj.Weights.ManipulatedVariablesRate = [15, 15];
    mpcobj.Weights.ManipulatedVariables = [6, 3];
    
    
    %  LINEARIZED KALMAN FILTER
    % Generate bus for parameters in Kalman Filter
    busInfo = Simulink.Bus.createObject(controller_par);
    generatedBusName = busInfo.busName; 
    ICU_Par_Bus = eval(generatedBusName);
    
    % Weight matrices
    Qk = eye(2, 2)*5;
    Rk = 0.4699; % Based on the sensor's parameters
    
    % Initial values for Kalman Filter
    n_states = size(A, 1);
    IC_kf = [icu_Hovorka_x0.Q1_0; icu_Hovorka_x0.Q2_0; icu_Hovorka_x0.I_0; icu_Hovorka_x0.X1_0; icu_Hovorka_x0.X2_0; icu_Hovorka_x0.X3_0]; % Initial state vector
    
    IC_P = zeros(n_states^2,1); 

elseif controller_type == 3 % EKF
    % State-space representation
    [A, B, C, D] = Linearize_model(controller_par, icu_Hovorka_x0.Q1_0, icu_Hovorka_x0.Q2_0, icu_Hovorka_x0.I_0, icu_Hovorka_x0.X1_0, icu_Hovorka_x0.X2_0, icu_Hovorka_x0.X3_0);
    sys = ss(A, B, C, D);
    
    % Convert to discrete
    Ts = 1; % Sampling Time
    sys_discrete = c2d(sys, Ts); 
        
    % MPC
    % Prediction Horizon P and control hotizon M
    P = 240/Ts;
    M = 70/Ts;
    
    % create MPC object
    mpcobj = mpc(sys_discrete, Ts, P, M, [], []);
    setEstimator(mpcobj, 'custom');
    setoutdist(mpcobj, 'remove');
    
    % Manipulated Variable bounds
    % U_iv
    mpcobj.MV(1).Min = 0.005;
    mpcobj.MV(1).Max = 15;
    
    % D_iv
    mpcobj.MV(2).Min = 0;
    mpcobj.MV(2).Max = 100;
    
    
    % Weights 
    mpcobj.Weights.OutputVariables = 15;
    mpcobj.Weights.ManipulatedVariablesRate = [0.5, 1];
    mpcobj.Weights.ManipulatedVariables = [0.1, 0.2];
    
    
    % EXTENDED KALMAN FILTER
    % Generate bus for parameters in Kalman Filter
    busInfo = Simulink.Bus.createObject(controller_par);
    generatedBusName = busInfo.busName; 
    ICU_Par_Bus = eval(generatedBusName);
    
    % Weight matrices
    Qk = eye(2, 2) * 5;
    Rk = 0.4699; 
    
    % Initial values for Kalman Filter
    n_states = size(A, 1);
    IC_kf = [icu_Hovorka_x0.Q1_0; icu_Hovorka_x0.Q2_0; icu_Hovorka_x0.I_0; icu_Hovorka_x0.X1_0; icu_Hovorka_x0.X2_0; icu_Hovorka_x0.X3_0]; % Initial state vector
    
    IC_P = zeros(n_states^2,1);
end


% Update the model
modelName = 'Unified_model';
config_names = ["Yale", "DiscreteController", "LKF", "EKF"];
configName = config_names(controller_type+1);
run("Variants_configuration_data.m")

Simulink.VariantManager.activateModel(modelName,Configuration=configName)

set_param('Unified_model', 'SimulationCommand', 'update');


