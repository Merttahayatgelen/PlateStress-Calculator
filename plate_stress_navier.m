%% PlateStress-Calculator: Simply Supported Rectangular Thin Plate
% Theory  : Kirchhoff-Love Thin Plate Theory (Navier's Double Fourier Series)
% Loading : Uniformly distributed transverse load (q0)
% BCs     : Simply supported on all four edges (SSSS)
% Units   : SI (m, Pa, N) internally; displayed in mm and MPa.

clear; clc; close all;

a  = 1.0;        % Plate length along x-axis [m]
b  = 1.0;        % Plate width along y-axis [m]
h  = 0.01;       % Plate thickness [m]
E  = 200e9;      % Young's modulus (Structural Steel) [Pa]
nu = 0.30;       % Poisson's ratio [-]
q0 = 10e3;       % Uniform pressure load [Pa] (10 kPa)

N_terms = 25;    % Max odd Fourier term (m, n = 1, 3, ..., N_terms)
grid_n  = 60;    % Grid resolution for plotting

thickness_ratio = h / min(a, b);
if thickness_ratio > 0.1
    warning('Thin plate assumption violated (h/min(a,b) = %.3f > 0.1). Shear deformation is significant.', thickness_ratio);
end

D = (E * h^3) / (12 * (1 - nu^2));  % Flexural rigidity [N*m]

x = linspace(0, a, grid_n);
y = linspace(0, b, grid_n);
[X, Y] = meshgrid(x, y);

w   = zeros(size(X));
Mx  = zeros(size(X));
My  = zeros(size(X));
Mxy = zeros(size(X));

for m = 1:2:N_terms
    alpha_m = m * pi / a;
    sin_mx  = sin(alpha_m * X);
    cos_mx  = cos(alpha_m * X);
    
    for n = 1:2:N_terms
        beta_n = n * pi / b;
        sin_ny = sin(beta_n * Y);
        cos_ny = cos(beta_n * Y);
        
        q_mn = (16 * q0) / (pi^2 * m * n);
        w_mn = q_mn / (D * (alpha_m^2 + beta_n^2)^2);
        
        w = w + w_mn * sin_mx .* sin_ny;
      
       
        Mx  = Mx  + D * w_mn * (alpha_m^2 + nu * beta_n^2) * (sin_mx .* sin_ny);
        My  = My  + D * w_mn * (beta_n^2 + nu * alpha_m^2) * (sin_mx .* sin_ny);
        Mxy = Mxy - D * (1 - nu) * w_mn * (alpha_m * beta_n) * (cos_mx .* cos_ny);
    end
end

sigma_x  = (6 * Mx)  / h^2;
sigma_y  = (6 * My)  / h^2;
tau_xy   = (6 * Mxy) / h^2;

sigma_vm = sqrt(sigma_x.^2 - sigma_x.*sigma_y + sigma_y.^2 + 3*tau_xy.^2);

w_max      = max(w(:));
sigma_vmax = max(sigma_vm(:));
Mx_max     = max(Mx(:));

fprintf('=== PlateStress-Calculator Results (SSSS) ===\n');
fprintf('Plate Dimensions : %.2f m x %.2f m x %.1f mm\n', a, b, h*1e3);
fprintf('Uniform Load (q0): %.2f kPa\n', q0/1e3);
fprintf('Max Deflection   : %.4f mm\n', w_max*1e3);
fprintf('Max Bending M_x  : %.2f N*m/m\n', Mx_max);
fprintf('Max Von Mises    : %.2f MPa\n', sigma_vmax/1e6);

if w_max > h/2
    warning('Small deflection assumption violated (w_max = %.2f mm > h/2 = %.2f mm).', w_max*1e3, (h/2)*1e3);
end

if abs(a - b) < 1e-9 && abs(nu - 0.3) < 1e-9
    alpha_num = w_max * D / (q0 * a^4);
    beta_num  = Mx_max / (q0 * a^2);
    fprintf('\n--- Timoshenko Benchmark (Square Plate, nu=0.3) ---\n');
    fprintf('Deflection Coeff (alpha) : %.5f (Ref: 0.00406 | Err: %.2f%%)\n', alpha_num, abs(alpha_num-0.00406)/0.00406*100);
    fprintf('Moment Coeff (beta)      : %.5f (Ref: 0.04790 | Err: %.2f%%)\n', beta_num,  abs(beta_num-0.04790)/0.04790*100);
end

figure('Name', 'Plate Analysis Results', 'Color', 'w', 'Position', [100, 100, 1100, 450]);

subplot(1, 2, 1);
surf(X, Y, w*1e3, 'EdgeColor', 'none');
colormap(subplot(1,2,1), turbo);
colorbar;
xlabel('x [m]'); ylabel('y [m]'); zlabel('Deflection w [mm]');
title('3D Deflection Surface');
view(45, 30); grid on;

subplot(1, 2, 2);
contourf(X, Y, sigma_vm/1e6, 20, 'LineColor', 'none');
colormap(subplot(1,2,2), turbo);
colorbar;
xlabel('x [m]'); ylabel('y [m]');
title('Von Mises Stress Distribution [MPa]');
axis equal tight; grid on;

if ~exist('results', 'dir'), mkdir('results'); end
exportgraphics(gcf, 'results/plate_analysis_results.png', 'Resolution', 300);
fprintf('\nPlot saved to results/plate_analysis_results.png\n');
