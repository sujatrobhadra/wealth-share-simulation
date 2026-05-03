T = readtable('WID_Data_India.csv');

T.Properties.VariableNames{'sptinc_z_INPre_taxNationalIncomeTop1__ShareIndia'} = 'perc';
real_val = T{:, 'perc'};

years = 2000:2024;
dt = 1;

% Parameters
g = 0.018;
rate = 0.03;
sigma = 0.005;

N = length(years);
w_sim = zeros(N,1);
w_sim(1) = real_val(1);

for t = 1:N-1
    dW = sqrt(dt) * randn;

    w = w_sim(t);

    drift = g*w*(1 - w) - rate*w;
    diffusion = sigma*w;

    % Milstein correction term
    correction = 0.5 * sigma^2 * w * (dW^2 - dt);

    w_sim(t+1) = w + drift*dt + diffusion*dW + correction;
end

plot(years, w_sim, 'LineWidth', 2, 'DisplayName', 'Milstein Simulation'); hold on;

% legend('Actual Data', 'Milstein Simulation');
xlabel('Year');
ylabel('Inequality');
title('Milstein Method Simulation');
grid on;