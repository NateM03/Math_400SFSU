%% Math 400 Project 1 - Problem 1
% Radiation dosage at x = 2.5 in.
% Compare least-squares polynomials, degree-7 interpolant, cubic splines.

x = [0; 0.5; 1.0; 1.5; 2.0; 3.0; 3.5; 4.0];
y = [1.90; 2.39; 2.71; 2.98; 3.20; 3.20; 2.98; 2.74];
xstar = 2.5;

%% Smallest least-squares degree with max nodal residual < tol
n = numel(x);
d1 = NaN; r1 = NaN;
for k = 0:(n - 1)
    p = polyfit(x, y, k);
    r = max(abs(polyval(p, x) - y));
    if r < 1e-4
        d1 = k; r1 = r; break;
    end
end
d2 = NaN; r2 = NaN;
for k = 0:(n - 1)
    p = polyfit(x, y, k);
    r = max(abs(polyval(p, x) - y));
    if r < 1e-6
        d2 = k; r2 = r; break;
    end
end
fprintf('Smallest LS degree for max |resid| < 1e-4: d = %g, max |resid| = %.4e\n', d1, r1);
fprintf('Smallest LS degree for max |resid| < 1e-6: d = %g, max |resid| = %.4e\n', d2, r2);

p5 = polyfit(x, y, 5);
p6 = polyfit(x, y, 6);
p7 = polyfit(x, y, 7);
r5 = max(abs(polyval(p5, x) - y));
r6 = max(abs(polyval(p6, x) - y));
fprintf('LS degree 5: max |residual| = %.4e\n', r5);
fprintf('LS degree 6: max |residual| = %.4e\n', r6);
fprintf('Deg-7 interpolant: max |residual| = %.4e\n', max(abs(polyval(p7, x) - y)));

%% Cubic splines
% MATLAB spline(): not-a-knot end conditions (piecewise cubic, C^2).
pp_nak = spline(x, y);
y_nak_star = ppval(pp_nak, xstar);

% Natural spline (second derivative zero at ends): Curve Fitting Toolbox csape
if exist('csape', 'file') == 2
    pp_nat = csape(x, y, 'variational');
    y_nat_star = ppval(pp_nat, xstar);
else
    warning('csape not found (Curve Fitting Toolbox). Natural spline value skipped.');
    pp_nat = [];
    y_nat_star = NaN;
end

fprintf('\n--- Estimates at x = 2.5 in. (dosage in 10^5 rads/hr) ---\n');
fprintf('LS deg 5:                  %.6f\n', polyval(p5, xstar));
fprintf('LS deg 6:                  %.6f\n', polyval(p6, xstar));
fprintf('Deg-7 interpolant:         %.6f\n', polyval(p7, xstar));
if ~isnan(y_nat_star)
    fprintf('Natural cubic spline:      %.6f\n', y_nat_star);
end
fprintf('Not-a-knot cubic spline:   %.6f\n', y_nak_star);

%% Plot
xx = linspace(-0.05, 4.05, 400);
figure('Name', 'Problem 1 - Radiation dosage');
hold on;
plot(xx, polyval(p5, xx), 'DisplayName', 'LS deg 5');
plot(xx, polyval(p6, xx), 'DisplayName', 'LS deg 6');
plot(xx, polyval(p7, xx), 'DisplayName', 'deg-7 interpolant');
plot(xx, ppval(pp_nak, xx), 'DisplayName', 'not-a-knot spline');
if ~isempty(pp_nat)
    plot(xx, ppval(pp_nat, xx), '--', 'DisplayName', 'natural spline');
end
scatter(x, y, 36, 'k', 'filled', 'DisplayName', 'data');
yl = ylim;
plot([xstar xstar], yl, '--', 'Color', [0.5 0.5 0.5]);
xlabel('Position (in.)');
ylabel('Dosage (10^5 rads/hr)');
title('Radiation dosage vs position');
legend('Location', 'best');
grid on;
hold off;
