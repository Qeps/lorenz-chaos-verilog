import numpy as np
import matplotlib.pyplot as plt

data = np.loadtxt("lorenz_log.txt")
x = data[:,0] / (2**24)
z = data[:,2] / (2**24)

plt.figure(figsize=(6,6))
plt.plot(x, z, '.', markersize=0.7)
plt.xlabel("x")
plt.ylabel("z")
plt.title("Atraktor Lorentza (FPGA sym)")
plt.show()
