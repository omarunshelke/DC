clc;
clear all;
close all;

pkg load communications;   % Needed in Octave

%% ----- Figure 1: BPSK Constellation -----
% Generate random bits
N = 1000;
data = randi([0 1], N, 1);

% BPSK Modulation (0→+1, 1→−1)
bpsk = 2*data - 1;

% Plot Constellation
figure(1);
plot(real(bpsk), imag(bpsk), 'bo');
title('BPSK Constellation');
xlabel('In-Phase');
ylabel('Quadrature');
axis([-2 2 -2 2]);
grid on;
axis equal;

%% ----- Figure 2: BER vs SNR for BPSK -----
SNR_dB = 0:2:12;             % SNR range
ber_sim = zeros(size(SNR_dB));
ber_theory = zeros(size(SNR_dB));

for i = 1:length(SNR_dB)
    % Add AWGN noise
    rx = awgn(bpsk, SNR_dB(i), 'measured');

    % Receiver decision: detect sign
    data_rx = rx > 0;

    % Compute BER
    [num, ber_sim(i)] = biterr(data, data_rx);

    % Theoretical BER for BPSK
    ber_theory(i) = 0.5 * erfc(sqrt(10^(SNR_dB(i)/10)));
end

% Plot BER curve
figure(2);
semilogy(SNR_dB, ber_sim, 'bo-', 'LineWidth', 1.5);
hold on;
semilogy(SNR_dB, ber_theory, 'r--', 'LineWidth', 1.5);
grid on;
xlabel('SNR (dB)');
ylabel('Bit Error Rate (BER)');
title('BPSK: Simulated vs Theoretical BER');
legend('Simulated BER', 'Theoretical BER');
