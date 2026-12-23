clc; clear;
%% Calculate Maximum Fault Current
S=225e6; V=115e3; X=0.18; Sf=S/X; 
I=S/(sqrt(3)*V); If=Sf/(sqrt(3)*V);
fprintf('Normal current: %.2f A \nFault current: %.2f A \n', I, If);

%% Burden Calculation
CTR=3000/5; C=800;
fprintf('CT Ratio: %.0f:5 A, C-Class: C%.0f \n', CTR*5, C);
CT_Burden=(C/100)*CTR/(3000/5);
Lead_Length=150;
R_Lead=1.2/1000*(2*Lead_Length);
R_relay=1.07;
Tot_Burden=CT_Burden+R_Lead+R_relay;

%% ANSI Test
Isec=If/CTR;
XR_ratio=20/3;
V_ansi=Isec*Tot_Burden*(1+XR_ratio);
fprintf('V_{ANSI}: %.2f V\n', V_ansi);

%% Accuracy Class Test
if V_ansi < C
    fprintf('%.2f V is less than %.0f V.\n', V_ansi, C);
else
    fprintf('%.2f V is greater than %.0f V.\n', V_ansi, C);
end