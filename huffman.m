clc;
clear all;
close all;
pkg load communications  % Load the Huffman functions
symbols = input('Enter the symbols as a vector (e.g. [1 2 3 4 5 6]): ');
p = input('Enter the corresponding probabilities (e.g. [0.1 0.2 0.2 0.2 0.1 0.2]): ');
if length(symbols) ~= length(p)
error('Number of symbols must match number of probabilities');
end
% Normalize probability vector just in case
p = p / sum(p);
% Entropy calculation
Hx = sum(p .* (-log2(p)));
% Generate Huffman dictionary
dict = huffmandict(symbols, p);  % Returns 1D cell array in Octave
% Manually compute average code length
avglen = 0;
for i = 1:length(symbols)
symbol = symbols(i);
code = dict{symbol};  % Index directly with symbol value
avglen = avglen + p(i) * length(code);
end
disp('Huffman Codes:');
for i = 1:length(symbols)
symbol = symbols(i);
fprintf('Symbol %d: Code = ', symbol);
disp(dict{symbol});
end
% Encode the message
msg = symbols;
hcode = huffmanenco(msg, dict);
decoded = huffmandeco(hcode, dict);
fprintf('¥nEntropy Hx: %.4f bits¥n', Hx);
fprintf('Average Code Length: %.4f bits¥n', avglen);
fprintf('Efficiency: %.2f%%¥n', (Hx / avglen) * 100);
