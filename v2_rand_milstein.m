T = readtable('WID_Data_India.csv');

T.Properties.VariableNames{'sptinc_z_INPre_taxNationalIncomeTop1__ShareIndia'} = 'perc';
real_val = T{:, 'perc'};

years = 2000:2024;
dt = 1;

% Parameters
g = 0.018;
sigma = 0.005;

% Define progressive tax function P(w)
P = @(w) 0.005 + 0.15*w;   % <-- change this freely

N = length(years);
w_sim = zeros(N,1);
w_sim(1) = real_val(1);

for t = 1:N-1
    dW = sqrt(dt) * randn;

    w = w_sim(t);

    drift = g*w*(1 - w) - P(w)*w;
    diffusion = sigma*w;

    % Milstein correction
    correction = 0.5 * sigma^2 * w * (dW^2 - dt);

    w_sim(t+1) = w + drift*dt + diffusion*dW + correction;

    % Keep in [0,1]
    w_sim(t+1) = max(0, min(1, w_sim(t+1)));
end


plot(years, w_sim, 'LineWidth', 2, DisplayName='Milstein Method'); hold on;


xlabel('Year');
ylabel('Inequality');
title('Milstein Simulation with General Progressive Tax');
grid on;