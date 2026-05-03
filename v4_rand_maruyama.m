T = readtable('WID_Data_India.csv');

T.Properties.VariableNames{'sptinc_z_GBPre_taxNationalIncomeTop1__ShareUnitedKingdom'} = 'perc';
real_val = T{:, 'perc'};

years = 2000:2024;
dt = 1;

% Parameters
g = 0.0006;
sigma = 0.005;

% Progressive tax rate
Q = @(w) 0.2 + 0.5*w;

N = length(years);
w_sim = zeros(N,1);
w_sim(1) = real_val(1);

for t = 1:N-1
    dW = sqrt(dt) * randn;

    w = w_sim(t);

    drift = (1 - Q(w)) * g * w * (1 - w);
    diffusion = sigma * w * dW;

    w_sim(t+1) = w + drift*dt + diffusion;

    w_sim(t+1) = max(0, min(1, w_sim(t+1)));
end

plot(years, real_val, 'b', 'LineWidth', 2, DisplayName='Actual Data'); hold on;
plot(years, w_sim, 'LineWidth', 2, DisplayName='Euler-Maruyama'); hold on;


xlabel('Year'); ylabel('Inequality');
title('Progressive Income Tax Model');
grid on;