clc
clear all


s = tf('s');
G1 = 1.5/(s+3);
G2 = 5/(s+2);
G3 = 1/(s+6);
G4 = 2/(2*s+1);
G5 = s/(s^2 +1);
H = 1/(s+1);

G2new = G2/G4;
PARALLEL1 = G1-G2;
SERIES1 = series(G3,G4);
FEEDBACK1 = feedback(SERIES1,H,+1);
SERIES2 = series(PARALLEL1,FEEDBACK1);
PARALLEL2 = G2new + SERIES2;
SERIES3 = series(PARALLEL2, G5);
Gs = SERIES3


