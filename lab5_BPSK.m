N = 100;
bits = randi([0 1], 1, N); % 1. Input bits
trellis = poly2trellis(3, [7 5]); % K=3, g1=7, g2=5
coded = convenc(bits, trellis); % 2. FEC: 200 bits
intl = reshape(coded, 10, 20); % 3. Block interleave (10×20)
intl = intl(:)';
bpsk = 2*intl - 1; % 4. BPSK: 0→-1, 1→+1
% Plot
subplot(3,1,1); stem(bits, 'filled'); title('Input Bits');
subplot(3,1,2); stem(intl, 'filled'); title('FEC + Interleaved Bits');
subplot(3,1,3); plot(bpsk); title('BPSK Waveform'); ylim([-1.2 1.2]);