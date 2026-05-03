T = readtable('WID_Data_USA.csv');

T.Properties.VariableNames{'sptinc_z_USPre_taxNationalIncomeTop1__ShareUSA'} = 'perc';
real_val = T{:, 'perc'};

years = 2000:2024;
dt = 1;

% Parameters
g = 0.01;
rate = 0.015;
sigma = 0.005;

N = length(years);
M = 1000; % number of simulations

w_paths = zeros(N, M);

% Initial condition
w_paths(1, :) = real_val(1);

for m = 1:M
    for t = 1:N-1
        dW = sqrt(dt) * randn;

        w = w_paths(t, m);

        drift = g*w*(1 - w) - rate*w;
        diffusion = sigma*w*dW;

        w_paths(t+1, m) = w + drift*dt + diffusion;
    end
end

% Mean trajectory
w_mean = mean(w_paths, 2);

plot(years, w_mean,'LineWidth', 2, 'DisplayName', 'USA'); hold on;

xlabel('Year');
ylabel('Wealth Share');
title('Monte Carlo Mean of Flat Tax');
grid on;