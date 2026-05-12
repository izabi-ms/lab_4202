clc;clear;
E=0:2:10;SF=8;N=2e3;K=5;
t=poly2trellis(3,[7 5]);
c=2*randi([0 1],1,SF)-1;
for k=1:length(E)
e1=0;e2=0;T=0;
while T<2e5
b=randi([0 1],1,N);
x=convenc(b,t);
s=1-2*x;
tx=repelem(s,SF).*repmat(c,1,length(s))/sqrt(SF);
n=(randn(size(tx))+1j*randn(size(tx)))/sqrt(10^(E(k)/10));
h=sqrt(K/(K+1))+sqrt(1/(2*(K+1)))*(randn+1j*randn);
y1=sum(reshape(real(tx+n),SF,[])'.*c,2)';
y2=sum(reshape(real(h*tx+n),SF,[])'.*c,2)';
d1=vitdec(y1<0,t,15,'trunc','hard');
d2=vitdec(y2<0,t,15,'trunc','hard');
e1=e1+sum(b~=d1(1:N));
e2=e2+sum(b~=d2(1:N));
T=T+N;
end
B1(k)=e1/T;
B2(k)=e2/T;
end
semilogy(E,B1,'o-',E,B2,'s-');grid on;
legend('AWGN','Rician');
xlabel('Eb/N0');ylabel('BER');
title('DS-CDMA');