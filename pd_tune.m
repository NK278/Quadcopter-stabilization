m=1;
J=0.02;
g=9.8;
s = tf('s');
Gx =-g/(s^2);
Gy = 1/(m*s^2);
C_pos= pidtune(Gx,'PID');
C_alt = pidtune(Gy,'PID');       % gives Kp, Kd for altitude

Gphi = 1/(J*s^2);
C_phi = pidtune(Gphi,'PID');     % pitch loop

disp(C_alt);
disp(C_pos);
disp(C_phi);