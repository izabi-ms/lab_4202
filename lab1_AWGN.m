clc;clear;
E=0:2:10;SF=8;R=.5;N=2e3;
t=poly2trellis(3,[7 5]);
c=2*randi([0 1],1,SF)-1;
for k=1:length(E)
e=0;T=0;
while e<200&&T<2e5
b=randi([0 1],1,N);
x=convenc(b,t);
s=1-2*x;
tx=repelem(s,SF).*repmat(c,1,length(s))/sqrt(SF);
rx=tx+randn(size(tx))/sqrt(2*R*10^(E(k)/10));
y=sum(reshape(rx,SF,[])'.*c,2)'/sqrt(SF);
d=vitdec(y<0,t,15,'trunc','hard');
e=e+sum(b~=d(1:N));
T=T+N;
end
B(k)=e/T;
end
semilogy(E,B,'o-');grid on;
xlabel('Eb/N0');ylabel('BER');
title('DS-CDMA in AWGN Channel');