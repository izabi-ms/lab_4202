N = 100;
bits = randi([0 1], 1, N); % 1. Source bits
t = poly2trellis(3, [7 5]); % K=3, rate-1/2 conv code
c = convenc(bits, t); % 2. FEC: 100 -> 200 bits
x = reshape(c, 20, 10)'; % 3. Block interleave (20 cols x 10 rows)
x = x(:)'; % read column-wise -> 200 bits
% 4. 4-QAM: map pairs to (±1 ± 1j)
% Even-indexed bits -> real(I), odd-indexed bits -> imag(Q)
s = (1 - 2*x(1:2:end)) + 1j*(1 - 2*x(2:2:end));
% -------------------- Three Waveforms --------------------
figure('Color','white');
subplot(3,1,1); stem(bits, 'filled', 'MarkerSize', 4);
title('Input Bits (100)'); ylim([-0.2 1.2]);
subplot(3,1,2); stem(x, 'filled', 'MarkerSize', 3);
title('FEC + Interleaved Bits (200)'); ylim([-0.2 1.2]);
subplot(3,1,3);
t = 1:length(s);
plot(t, real(s), 'b-', 'LineWidth', 1.2); hold on;
plot(t, imag(s), 'r-', 'LineWidth', 1.2);
title('4-QAM Baseband Waveform (I & Q)');
legend('I-channel','Q-channel','Location','best');
ylim([-1.5 1.5]); grid on;