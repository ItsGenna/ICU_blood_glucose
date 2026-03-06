# SW2 Glucose Control
This project was created by Matteo Gennari and Michele Taboni under the supervision of Lorenz Michael of the MedIT department at the RWTH Aachen University.

## Problem Statement
The management of hyperglycemia and hypoglycemia in Intensive Care Units (ICU) is critical for patient safety, because if not:
- Hyperglycemia: Suppresses immune cells and damages tissues.
- Hypoglycemia: very severe condition, as it causes cardiac stress and brain starvation.

We chose a safe range of 4.8÷7 mmol/l which was shown to reduce mortality rate in the critically ill [1].

Currently, hospitals rely on nurses to come and measure manually the glucose level and adjust the insulin infusion, based on certain protocols. One of these protocols is the Yale protocol [2], in which the adjustment is based on the current glucose level and the rate of change with respect to the previous measurements. However, these protocols present significant disadvantages:
- Large time interval between two measurements.
- Requires a trained professional.
- No possibility to reach a desired value of blood glucose: this protocol only allows us to reach a safe range of around 5.5 mmol/l.

We simulated the response of this protocol using a model of glucoregulation in the critically ill [3] in Simulink.
In this simulation, as in all the following, we assumed the patient was given one meal every 24 hours.

![Yale Protocol Simulation Plot](Pictures/Yale_simulation.png)

Due to introduction of CGM (continuous glucose measurement) sensors, it's possible to design controllers with faster updates. We tried two different approaches:
- Discrete controller obtained with classical loop shaping techniques.
- Modern control technique: Model Predictive Control and Extended Kalman Filter.



## Approaches
Our first approach was to design a simple controller through the loop shaping technique. We started by looking at our nonlinear system, whose equations are the following:

```math
\begin{cases} 
\frac{dQ_1(t)}{dt} = - \frac{Q_1(t)}{Q_1(t) + K_{M,N} \cdot V_G} F_{01} - \left[ S_{I,MOD} \ S_{IT} \ \frac{x_1(t)}{K_{M,T} + x_1(t)} \right] Q_1(t) + k_{12} \ Q_2(t) + S_{I,MOD} \cdot EGP_0 [1 - S_{IE} \ x_3(t)] \\[10pt] 
\frac{dQ_2(t)}{dt} = S_{I,MOD} \ S_{IT} \ \frac{x_1(t)}{K_{M,T} + x_1(t)} Q_1(t) - [k_{12} + S_{I,MOD} \ S_{ID} \ x_2(t)] \ Q_2(t) \\[10pt] 
\frac{dx_1}{dt} = -k_{a1} [x_1(t) - I(t)] \\[10pt] 
\frac{dx_2}{dt} = -k_{a2} [x_2(t) - I(t)] \\[10pt] 
\frac{dx_3}{dt} = -k_{a3} [x_3(t) - I(t)] \\[10pt] 
\frac{dI(t)}{dt} = \frac{1000}{60W} \ \frac{U_{IV}(t)}{V_I} + \frac{1}{V_I} \left[ M_I \left( \frac{Q_1}{V_G} - 5.5 \right) + U_{IE, BASAL} \ F_{IE, BASAL} \right] - k_e \ \frac{K_{M,I}}{I(t) + K_{M,I}} \ I(t) 
\end{cases}
```

Then, we linearized it around the desired glucose value of $G_p=5.5 \text{ mmol/L}$.
This was done for the parameters coming from the mean patient. All the patient parameters can be found in the folder `Patient_parameters`. The mean patient is a patient whose parameters are equal to the mean value from [3]. 

This can be expressed in the standard state-space form:

```math
\begin{bmatrix}
\dot{Q}_1 \\ \dot{Q}_2 \\ \dot{I} \\ \dot{x}_1 \\ \dot{x}_2 \\ \dot{x}_3
\end{bmatrix}
= 
\begin{bmatrix} 
-F_{01} \frac{K_{M,N} \cdot V_G}{(Q_1 + V_G \cdot K_{M,N})^2}\bigg|_{Q_1^*} - S_{I,MOD} \ S_{IT} \frac{x_1}{x_1 + K_{M,T}}\bigg|_{x_1^*} & k_{12} & 0 & -S_{I,MOD} \ S_{IT} \frac{K_{M,T}}{(x_1 + K_{M,T})^2} Q_1 \bigg|_{x_1^*, Q_1^*} & 0 & -S_{I,MOD} \ EGP_0 \ S_{IE} \\
S_{I,MOD} \ S_{IT} \frac{x_1}{x_1 + K_{M,T}}\bigg|_{x_1^*} & -k_{12} - S_{I,MOD} \ S_{ID} \ x_2 \bigg|_{x_2^*} & 0 & S_{I,MOD} \ S_{IT} \frac{K_{M,T}}{(K_{M,T} + x_1)^2} Q_1 \bigg|_{x_1^*, Q_1^*} & -S_{I,MOD} \ S_{ID} \ Q_2 \bigg|_{Q_2^*} & 0 \\
\frac{M_I}{V_G V_I} & 0 & -\frac{k_e K_{M,I}}{(K_{M,I} + I)^2}\bigg|_{I^*} & 0 & 0 & 0 \\
0 & 0 & k_{a1} & -k_{a1} & 0 & 0 \\
0 & 0 & k_{a2} & 0 & -k_{a2} & 0 \\
0 & 0 & k_{a3} & 0 & 0 & -k_{a3} 
\end{bmatrix} 
\begin{bmatrix} 
Q_1 \\ Q_2 \\ I \\ x_1 \\ x_2 \\ x_3 
\end{bmatrix} 
+ 
\begin{bmatrix} 
0 \\ 0 \\ \frac{1000}{60 W V_I} \\ 0 \\ 0 \\ 0 
\end{bmatrix} U_{IV}
```

After this, we used continuous-time loop shaping to define a controller with sufficient performance and discretized it using the Tustin method.
Using this type of controller, the results are the following:
- Good results in terms of reference tracking and disturbance and noise (coming from the CGM device used to measure the blood glucose) rejection.
- Requires the evaluation of the linearized state-space matrices in a specific equilibrium position that must be known for each patient in terms of state variables. Since the system changes, also the controller has to be re-designed for the new parameters.

![Discrete Controller Simulation Plot](Pictures/Discrete_controller_sim.png)

Then, we moved to Model Predictive Control: this also allowed to also add another input: the intravenous Glucose. At first, we used a Linear Kalman Filter (with a custom function and mean parameters) with a classic MPC controller. Then, to improve performance and robustness, we moved to an extended Kalman filter with an Adaptive MPC. 



The idea of this setup is to substitute at each time step the current state estimate into our jacobians, effectively linearizing our equations at each time step based on the current position. This same model is then used also by the Adaptive MPC controller.

The results with the Model Predictive Control and Extended Kalman Filter are the following:
- Thanks to the Extended Kalman Filter it's possible to estimate, for each value coming from the CGM, the current state variables and it is possible to substitute these values inside the state-space matrices so that the MPC "is aware" of the current situation. Then, by just adding a reference trajectory the quadratic optimization problem solved by the MPC is able to generate a control action that follows the objective.
- Very good results in terms of reference tracking and disturbance rejection, the noise was already limited through the EKF.

![MPC with EKF Simulation](Pictures/EKF_sim.png)

The results with the LKF are similar to these, but the performance changes drastically based on the parameter of the patient. If the controller knows the parameters of the patient it works well, but in a real application this wouldn't be possible.
We also tried to control a patient with variable insulin sensitivity, showing promising results, although an analysis of the robustness under these conditions is required.

## Software Requirements
This code was developed in MATLAB 2025b, therefore it may not be compatible with previous versions.
The following Add-Ons are also required:
- Simulink
- Adaptive Control Toolbox
- Model Predictive Control Toolbox
- Control System Toolbox
- Variant Manager for Simulink

## Usage
To make more intuitive the use of this software, all the controller types can be tested using a unified Simulink model, called `Unified_model.slx`.

In order to run it, it's required to run the setup file, called `Setup_all.m`. In this file, it's possible to set the controller type by using the parameter `controller_type`.

The mapping between controller type value and controller is the following:
- 0: Yale
- 1: DiscreteController
- 2: LKF
- 3: EKF

The patient's parameters can be chosen from the parameter dataset in the folder `Patients` by setting the value of the variable `patient_par_idx`, where the value of this parameter corresponds to the patient number.
If it's set to zero, the mean parameters are used.

Moreover, for the controller based on the EKF with the Adaptive MPC, it's possible to set separately the parameters of the controller by assigning the desired value to the variable `controller_par_idx` in the same way as before. 
This can be useful because, if we use the mean parameters to control other patients, the controller is independent from the specific patient we are trying to control.

The initial states for the simulation can be set from the file `Hovorka_ICU_initial_state.m`.

In summary, the steps should be the following:
- Open `Unified_model.slx`.
- Open `Setup_all.m` and adjust the desired parameters.
- Run `Setup_all.m`.
- Run `Unified_model.slx`.

Note that the simulation can take some time, especially with the EKF.

## Authors and acknowledgment
We would like to thank Michael Lorenz and the MedIT department for their help during the whole semester. It was a very productive collaboration and we are thankful for the trust they gave us.

## References
[1] Van den Berghe G, Wouters P, Weekers F, et al. Intensive insulin therapy in critically ill patients.  
[2] Goldberg PA, Siegel M, Sherwin RS, et al. Implementation of a Safe and Effective Insulin Infusion Protocol in a Medical Intensive Care Unit.  
[3] Hovorka R, Chassin LJ, Ellmerer M, et al. A simulation model of glucose regulation in the critically ill.
