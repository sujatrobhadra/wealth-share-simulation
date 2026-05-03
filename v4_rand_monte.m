T = readtable('WID_Data_USA.csv');

T.Properties.VariableNames{'sptinc_z_USPre_taxNationalIncomeTop1__ShareUSA'} = 'perc';
real_val = T{:, 'perc'};

years = 2000:2024;
dt = 1;

% Parameters
g = 0.01;
sigma = 0.005;

% Progressive tax rate
Q = @(w) 0.2 + 0.5*w;

N = length(years);
M = 1000;

w_paths = zeros(N, M);
w_paths(1, :) = real_val(1);

for m = 1:M
    for t = 1:N-1
        dW = sqrt(dt) * randn;

        w = w_paths(t, m);

        drift = (1 - Q(w)) * g * w * (1 - w);
        diffusion = sigma * w * dW;

        w_paths(t+1, m) = w + drift*dt + diffusion;

        % Keep bounded
        w_paths(t+1, m) = max(0, min(1, w_paths(t+1, m)));
    end
end

% Mean trajectory
w_mean = mean(w_paths, 2);

plot(years, w_mean, 'LineWidth', 2, DisplayName='USA'); hold on;

xlabel('Year'); ylabel('Wealth Share');
title('Monte Carlo Mean of Progressive Income Tax');
grid on;