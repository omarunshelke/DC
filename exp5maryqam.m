clc;
clear all;
close all;

pkg load communications;   % Load communication functions

M = 16;                    % 16-PSK
x = 0:M-1;                 % Symbol sequence

%% ----- Figure 1: Ideal 16-PSK Constellation -----
z = pskmod(x, M);
figure(1);
scatterplot(z);
title('16-PSK Ideal Constellation');
xlabel('In-Phase');
ylabel('Quadrature');
grid on;
axis([-1.2 1.2 -1.2 1.2]);

%% ----- Figure 2: 16-PSK with Noise (SNR = 10 dB) -----
data = randi([0 M-1], 1000, 1);
txSig = pskmod(data, M);
rxSig = awgn(txSig, 10, 'measured');
figure(2);
scatterplot(rxSig);
title('16-PSK with Noise (SNR = 10 dB)');
grid on;

%% ----- Figure 3: 16-QAM Constellation -----
y = qammod(x, M);
figure(3);
scatterplot(y);
title('16-QAM Constellation');
xlabel('In-Phase');
ylabel('Quadrature');
grid on;
axis equal;
