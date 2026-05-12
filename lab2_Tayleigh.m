clc;clear;
E=0:2:10;N=2e3;SF=8;R=.5;
t=poly2trellis(3,[7 5]);
c=2*randi([0 1],1,SF)-1;
for k=1:length(E)
a=0;r=0;T=0;
while T<2e5
b=randi([0 1],1,N);
s=1-2*convenc(b,t);
tx=repelem(s,SF).*repmat(c,1,length(s))/sqrt(SF);
n=(randn(size(tx))+1j*randn(size(tx)))/sqrt(2*R*10^(E(k)/10));
% AWGN
y=sum(reshape(real(tx+n),SF,[])'.*c,2)';
d=vitdec(y<0,t,15,'trunc','hard');
a=a+sum(b~=d(1:N));
% Rayleigh
h=(randn(size(tx))+1j*randn(size(tx)))/sqrt(2);
y=sum(reshape(real((h.*tx+n)./h),SF,[])'.*c,2)';
d=vitdec(y<0,t,15,'trunc','hard');
r=r+sum(b~=d(1:N));
T=T+N;
end
A(k)=a/T;
B(k)=r/T;
end
semilogy(E,A,'o-',E,B,'s-');grid on;
legend('AWGN','Rayleigh');
xlabel('Eb/N0');ylabel('BER');
title('DS-CDMA');