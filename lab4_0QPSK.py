import numpy as np
import matplotlib.pyplot as plt

N = 10**5
E = range(0, 11, 2)
BER = []
p = [0, np.pi/2, np.pi, -np.pi/2]
s = [[0,0],[0,1],[1,1],[1,0]]

for e in E:
    b = np.random.randint(0,2,(N//2,2))
    # map bits to phase steps
    idx = [s.index(list(x)) for x in b]
    tx = np.exp(1j*(np.pi/4 + np.cumsum([p[i] for i in idx])))
    # channel
    rx = tx + (np.random.randn(len(tx)) + 1j*np.random.randn(len(tx))) / np.sqrt(4*10**(e/10))
    
    # detection
    d = np.angle(rx * np.conj(np.r_[1+1j, rx[:-1]]))
    out = [[0,0] if np.argmin(abs(np.angle(np.exp(1j*(x-np.array(p))))))==0 else
           [0,1] if np.argmin(abs(np.angle(np.exp(1j*(x-np.array(p))))))==1 else
            [1,1] if np.argmin(abs(np.angle(np.exp(1j*(x-np.array(p))))))==2 else
            [1,0] for x in d]
    BER.append(np.mean(b != np.array(out)))
    
plt.semilogy(list(E), BER, 'o-')
plt.grid(); plt.title("OQPSK")
plt.show()
