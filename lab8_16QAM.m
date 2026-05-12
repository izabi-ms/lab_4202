N = 100;
bits = randi([0 1], 1, N); % 1. Input
t = poly2trellis(3, [7 5]);
c = convenc(bits, t); % 2. FEC: 200 bits
x = reshape(c, 20, 10)'; % 3. Interleave
x = x(:)';
s = qammod(bi2de(reshape(x, 4, [])', 'left-msb'), 16); % 4. 16-QAM
% -------------------- Three Waveforms --------------------
figure;
subplot(3,1,1); stem(bits,'filled'); title('Input Bits');
subplot(3,1,2); stem(x,'filled'); title('FEC + Interleaved Bits');
subplot(3,1,3);
plot(real(s),'b','LineWidth',1.2); hold on;
plot(imag(s),'r','LineWidth',1.2);
title('16-QAM Baseband (I & Q)'); legend('I','Q'); grid on;