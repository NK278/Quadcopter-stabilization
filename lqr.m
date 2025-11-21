g = 9.8;
m = 1.0;        % your mass
J = 0.02;       % your inertia

A = [0 0 0 1 0 0;
     0 0 0 0 1 0;
     0 0 0 0 0 1;
     0 0 -g 0 0 0;
     0 0 0 0 0 0;
     0 0 0 0 0 0];

B = [0   0;
     0   0;
     0   0;
     0   0;
     1/m 0;
     0   1/J];
% Penalise x, y, phi strongly; velocities moderately
Q = diag([10  10  50  1  1  5]);

% Penalise inputs a bit (thrust & torque)
R = diag([0.1 0.1]);
[K,~,~] = lqr(A,B,Q,R);   % K is 2x6
K_lqr = -K;               % save this in workspace
disp(K_lqr);