%% Math 400 Project 1 - Problem 3
% Periodic cubic spline for star S (Big Dipper), test vs second observation set.
% Uses t = phase + 120 on one period [0, 240]; y(0) = y(240) from periodicity.

phase_train = [-110; -80; -40; -10; 30; 80; 110];
mag_train = [7.98; 8.95; 10.71; 11.70; 10.01; 8.23; 7.86];
t_train = phase_train + 120;

y_seam = 0.5 * (mag_train(1) + mag_train(end));
t_ext = [0; t_train; 240];
y_ext = [y_seam; mag_train; y_seam];

if exist('csape', 'file') ~= 2
    error('csape requires Curve Fitting Toolbox. Install or use campus MATLAB with Splines.');
end

pp = csape(t_ext, y_ext, 'periodic');

phase_test = [-100; -60; -20; 20; 60; 100];
mag_test = [8.37; 9.40; 11.39; 10.84; 8.53; 7.89];
t_test = phase_test + 120;
mag_pred = ppval(pp, t_test);

fprintf('Phase (test)  Observed mag  Spline pred  |error|\n');
for i = 1:numel(phase_test)
    fprintf('%8.1f      %10.4f    %10.4f    %8.4f\n', ...
        phase_test(i), mag_test(i), mag_pred(i), abs(mag_pred(i) - mag_test(i)));
end
rmse = sqrt(mean((mag_pred - mag_test).^2));
fprintf('\nRMSE (test): %.6f\n', rmse);

%% Plot
tt = linspace(0, 240, 500);
figure('Name', 'Problem 3 - Star S periodic spline');
hold on;
plot(tt, ppval(pp, tt), 'DisplayName', 'periodic cubic spline');
scatter(t_train, mag_train, 36, 'k', 'filled', 'DisplayName', 'train');
scatter(t_test, mag_test, 50, 's', 'filled', 'DisplayName', 'test (observed)');
scatter(t_test, mag_pred, 40, 'x', 'LineWidth', 1.5, 'DisplayName', 'test (spline)');
xlabel('t = phase + 120 (deg)');
ylabel('Magnitude');
title('Star S light curve — periodic spline');
legend('Location', 'best');
grid on;
hold off;
