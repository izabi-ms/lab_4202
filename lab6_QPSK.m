N = 100;
bits = randi([0 1], 1, N); % 1. Source bits
t = poly2trellis(3, [7 5]); % K=3, rate-1/2 conv code
c = convenc(bits, t); % 2. FEC: 100 -> 200 bits
x = reshape(c, 20, 10)'; % 3. Block interleave (write row-wise,
x = x(:)'; % read column-wise)
s = (1-2*x(1:2:end)) + 1j*(1-2*x(2:2:end)); % 4. QPSK: 0/1 -> +/-1 on I & Q
% -------------------- Waveforms --------------------
figure;
subplot(3,1,1); stem(bits, 'filled');
title('Input Bits');
subplot(3,1,2); stem(x, 'filled');
title('FEC + Interleaved Bits');
subplot(3,1,3);
plot(real(s), 'b', 'LineWidth', 1.2); hold on;
plot(imag(s), 'r', 'LineWidth', 1.2);
title('QPSK Baseband Waveform');
legend('I (In-phase)', 'Q (Quadrature)', 'Location','best');
grid on; ylim([-1.2 1.2]);