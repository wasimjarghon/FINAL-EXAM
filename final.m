 clc;
 clear;
 close all;

% wn = 20 ; zeta = 0.25 ; 2zeta wn = 10 ; wn^2 = 400

 s = tf('s');
% 
% %%  System
 G = 400/(s^2 + 10*s + 400);
% 
 disp('Transfer Function G(s):');
 G
infoOpen = stepinfo(G);
TrOpen = infoOpen.RiseTime
TpOpen = infoOpen.PeakTime
TsOpen = infoOpen.SettlingTime
POopen = infoOpen.Overshoot

EssOpen = 1 - dcgain(G)
% 
% %% ===============================
% Open Loop Step Response
 figure;
 step(G);
 title('Open Loop Step Response (Unstable System)');
 grid on;

% % PID Controller
% 
 Kp = 5;
Ki = 32;
% 
figure;
hold on;
 Kd_values = [0.5 1 2 4];
% 
 for Kd = Kd_values
    C = Kp + Ki/s + Kd*s;
     T = feedback(C*G,1);
     step(T);
     infoP = stepinfo(T);
     Ess = 1 - dcgain(T);

    fprintf('For Kd = %.2f:\n', Kd);
    fprintf('Rise Time Tr = %.4f sec\n', infoP.RiseTime);
    fprintf('Peak Time Tp = %.4f sec\n', infoP.PeakTime);
    fprintf('Settling Time Ts = %.4f sec\n', infoP.SettlingTime);
    fprintf('Percent Overshoot PO = %.2f %%\n', infoP.Overshoot);
    fprintf('Steady-State Error Ess = %.4f\n\n', Ess);
 end
% 
 legend('Kd=0','Kd=1','Kd=5','Kd=10');
 title('PID Controller Response');
 grid on;