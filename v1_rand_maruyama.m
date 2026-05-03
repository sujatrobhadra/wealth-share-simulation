T = readtable('WID_Data_India.csv');

T.Properties.VariableNames{'sptinc_z_INPre_taxNationalIncomeTop1__ShareIndia'} = 'perc';
real_val = T{:, 'perc'};

years = 2000:2024;
dt = 1; 

% Parameters
g = 0.018;
rate = 0.03;
sigma = 0.005; % noise strength

% Initialize
N = length(years);
w_sim = zeros(N,1);
w_sim(1) = real_val(1);

% Simulation loop
for t = 1:N-1
    dW = sqrt(dt) * randn; % Wiener increment
    
    drift = g * w_sim(t) * (1 - w_sim(t)) - rate * w_sim(t);
    diffusion = sigma * w_sim(t) * dW;
    
    w_sim(t+1) = w_sim(t) + drift * dt + diffusion;
end

plot(years, real_val, 'b', 'LineWidth', 2, 'DisplayName','Actual Data'); hold on;
plot(years, w_sim, 'LineWidth', 2, 'DisplayName', 'Stochastic Model'); hold on;
% legend('Actual Data', 'Stochastic Model');
xlabel('Year');
ylabel('Inequality');
title('Stochastic Inequality Model with Taxation');
grid on;