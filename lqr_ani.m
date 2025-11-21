out=sim('untitled1.slx');
ts = out.simout;
t  = ts.Time;
X  = ts.Data;     % [x y phi xdot ydot phidot]
% ---- reshape to N x 6 ----
X = permute(raw,[3 1 2]);   % N x 6 x 1
X = reshape(X,[],6);        % N x 6

% keep only finite samples
mask = all(isfinite(X), 2); % N x 1 logical
t  = t(mask);
X  = X(mask,:);

x   = X(:,1);
y   = X(:,2);
phi = X(:,3);
%% === Plot 1: x(t) ===
figure;
plot(t, X(:,1), 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('x (m)'); grid on;
print('plot_x_lqr.png','-dpng','-r300');

%% === Plot 2: y(t) ===
figure;
plot(t, X(:,2), 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('y (m)'); grid on;
print('plot_y_lqr.png','-dpng','-r300');

%% === Plot 3: phi(t) ===
figure;
plot(t, X(:,3), 'LineWidth', 1.5);
xlabel('Time (s)'); ylabel('\phi (rad)'); grid on;
print('plot_phi_lqr.png','-dpng','-r300');

%% ==== Rise time & settling time (needs Control System Toolbox) ====
info_x   = stepinfo(X(:,1), t);  % for x(t)
info_y   = stepinfo(X(:,2), t);  % for y(t)
info_phi = stepinfo(X(:,3), t);  % for phi(t)

fprintf('x:   Rise = %.4f s, Settling = %.4f s\n', info_x.RiseTime,   info_x.SettlingTime);
fprintf('y:   Rise = %.4f s, Settling = %.4f s\n', info_y.RiseTime,   info_y.SettlingTime);
fprintf('\phi: Rise = %.4f s, Settling = %.4f s\n', info_phi.RiseTime, info_phi.SettlingTime);
