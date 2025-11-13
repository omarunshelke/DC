clc;
clear all;
close all;
% Define qfunc manually for Octave (if no communications package)
qfunc = @(x) 0.5 * erfc(x / sqrt(2));
% Parameters
N = 1e6;
EbN0_dB = 0:1:10;
% Number of bits
% Eb/N0 in dB
ber_sim = zeros(size(EbN0_dB)); % Store simulated BER
% Generate random bits
data = randi([0 1], 1, N);
% BPSK modulation: 0 -> -1, 1 -> +1
tx = 2 * data - 1;
% Loop over Eb/N0 values
for i = 1:length(EbN0_dB)
EbN0 = 10^(EbN0_dB(i)/10);
noise_var = 1/(2*EbN0);
% Convert dB to linear
% Noise variance
noise = sqrt(noise_var) * randn(1, N);  % AWGN
rx = tx + noise;
% Received signal
data_hat = rx > 0;
ber_sim(i) = sum(data ~= data_hat) / N;
end
% Theoretical BER
ber_theory = qfunc(sqrt(2 * 10.^(EbN0_dB/10)));
% Plot results
% BPSK demodulation
semilogy(EbN0_dB, ber_sim, 'bo-', 'LineWidth', 2); hold on;
semilogy(EbN0_dB, ber_theory, 'r--', 'LineWidth', 2);
grid on;
legend('Simulated BER', 'Theoretical BER');
xlabel('Eb/N0 (dB)');
ylabel('Bit Error Rate (BER)');
t
 itle('BER Performance of BPSK over AWGN Channel');
