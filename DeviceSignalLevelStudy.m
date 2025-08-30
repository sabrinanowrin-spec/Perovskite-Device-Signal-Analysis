% Thickness (cm), Jsc (mA/cm²), Voc (V), Pmax (mW/cm²?), FF (%)
thickness = [0.03 0.05 0.06 0.07 0.08 0.09 0.10];
Efficiency = [15.80012 15.95252 15.87138 15.71559 15.49353 15.21554 14.88797];
Voc = [1.34495 1.32297 1.31649 1.31152 1.30764 1.30449 1.30183];
FF = [82.36215 83.48253 84.05251 84.26233 84.24161 84.08682 83.85752];
Jsc = [14.26353 14.44389 14.34322 14.22077 14.06485 13.87138 13.63759];

%% Map Jsc to normalized signal amplitude
amp_norm = Jsc / max(Jsc); % 0–1 normalized amplitude
 
%% Simulate a simple BPSK link
Nbits = 1e5; % number of bits
EbN0_dB = 0:2:12; % SNR range
ber_vs_thick = zeros(length(thickness), length(EbN0_dB));

rng(0); % reproducible

for ti = 1:length(thickness)
    amp = amp_norm(ti); % amplitude for this thickness
    bits = randi([0 1], Nbits, 1);
    tx_symbols = amp*(2*bits-1); % BPSK mapping scaled by amplitude
    
    for k = 1:length(EbN0_dB)
        EbN0_lin = 10^(EbN0_dB(k)/10);
        noiseVar = (amp^2) / (2*EbN0_lin);
        rx = tx_symbols + sqrt(noiseVar)*randn(size(tx_symbols));
        bits_hat = rx > 0;
        ber_vs_thick(ti,k) = mean(bits ~= bits_hat);
    end
end
 %% Plot results
 % Efficiency vs Thickness
figure;
plot(thickness, efficiency,'-o','LineWidth',1.4); grid on;
xlabel('Thickness'); ylabel('Efficiency (%)'); title('Efficiency vs Thickness');

% BER vs Eb/N0
figure;
semilogy(EbN0_dB, ber_vs_thick','-o','LineWidth',1.2); grid on;
xlabel('Eb/N0 (dB)'); ylabel('BER'); title('BER vs Eb/N0 for each thickness');
legend(arrayfun(@(x) sprintf('t=%.2f',x), thickness,'UniformOutput',false),'Location','southwest');

% BER at fixed Eb/N0 vs Thickness
EbN0_fixed_dB = 6;
[~, idxEb] = min(abs(EbN0_dB - EbN0_fixed_dB));
BER_fixed = ber_vs_thick(:, idxEb);
figure;
semilogy(thickness, BER_fixed,'-s','LineWidth',1.6); grid on;
xlabel('Thickness'); ylabel(sprintf('BER @ %d dB', EbN0_dB(idxEb)));
title('Thickness vs BER (mapping)');

