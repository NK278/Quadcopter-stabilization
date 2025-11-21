%% Run simulation (change model name if needed)
model = 'pd_cnt';   % e.g. 'QuadSim'
out=sim(model);

%% Extract states from workspace variable 'state_log'
% assume you already did: out = sim('YourModelName');

% assume you already ran:
% out = sim('YourModelName');

ts = out.simout;          % timeseries from Simulink
t  = ts.Time;
X  = ts.Data;             % [x y phi xdot ydot phidot]

% keep only finite samples (just in case)
mask = all(isfinite(X), 2);
t  = t(mask);
X  = X(mask,:);

x   = X(:,1);
y   = X(:,2);
phi = X(:,3);

L = 1.0;                  % arm length for drawing

% ----- set up figure & fixed axis limits -----
figure; hold on; grid on; axis equal;
xlabel('x (m)'); ylabel('y (m)');

if isempty(x)
    error('No finite data to animate');
end

xMin = min(x) - 2;  xMax = max(x) + 2;
yMin = min(y) - 2;  yMax = max(y) + 2;

% avoid equal limits (flat trajectory)
if xMin == xMax, xMin = xMin - 1; xMax = xMax + 1; end
if yMin == yMax, yMin = yMin - 1; yMax = yMax + 1; end

xlim([xMin xMax]);
ylim([yMin yMax]);

body   = plot(nan,nan,'LineWidth',4);
center = plot(nan,nan,'o','MarkerSize',10,'MarkerFaceColor','k');
trail  = plot(nan,nan,'--');
% ----- video setup -----
v = VideoWriter('quad_anim_pd.mp4','MPEG-4');  % file name + format
v.FrameRate = 30;                           % fps (change if you like)
open(v);

% ----- animation loop -----
skip = 5;
for k = 1:skip:length(t)
    xc = x(k); yc = y(k); th = phi(k);

    if ~isfinite(xc) || ~isfinite(yc) || ~isfinite(th)
        continue;   % skip bad samples
    end

    p1 = [xc; yc] + 0.5*L*[cos(th); sin(th)];
    p2 = [xc; yc] - 0.5*L*[cos(th); sin(th)];

    set(body,  'XData',[p1(1) p2(1)], 'YData',[p1(2) p2(2)]);
    set(center,'XData', xc,           'YData', yc);
    set(trail, 'XData', x(1:k),       'YData', y(1:k));

    title(sprintf('t = %.2f s', t(k)));
    drawnow;
    frame = getframe(gcf);  % capture current figure
    writeVideo(v, frame);   % write to video

end
close(v);
disp('Saved animation to quad_anim.mp4');

