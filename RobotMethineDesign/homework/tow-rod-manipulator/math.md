# 数学过程
o点(杆1表示)
$$\begin{aligned}
    r^o_1 &= R^1_o + A^1_o \cdot \bar{u}^o_1 \\
    \bar{u^o_1} &= \begin{bmatrix} -\frac{29}{2} \\ 0 \end{bmatrix} \\
\end{aligned}$$
a点
- 杆1表示
$$\begin{aligned}
    r^a_1 &= R^1_o + A^1_o \cdot \bar{u}^a_1 \\
    \bar{u^a_1} &= \begin{bmatrix} \frac{29}{2} \\ 0 \end{bmatrix} \\
\end{aligned}$$
- 杆2表示
$$\begin{aligned}
    r^a_2 &= R^2_o + A^2_o \cdot \bar{u}^a_2 \\
    \bar{u^a_2} &= \begin{bmatrix} -\frac{26}{2} \\ 0 \end{bmatrix} \\
\end{aligned}$$
P点(杆2表示)
$$\begin{aligned}
    r^p_o &= R^2_o + A^2_o \cdot \bar{u}^p_2 \\
    \bar{u^p_2} &= \begin{bmatrix} \frac{26}{2} \\ 0 \end{bmatrix} \\
\end{aligned}$$

## 杆件1
$$\begin{aligned}
    r^p_o &= R^1_o + A^1_o \cdot \bar{u}^p_1 \\
    R^1_o &= \begin{bmatrix} \frac{29}{2} \cdot \sin(\theta^1_o) \\ \frac{29}{2} \cdot \cos(\theta^1_o)\end{bmatrix} \\
    A^1_o &= \begin{bmatrix} \cos(\theta^1_o) & -\sin(\theta^1_o) \\ \sin(\theta^1_o) & \cos(\theta^1_o)\end{bmatrix} 
\end{aligned}$$ 

# 杆件2
$$\begin{aligned}
    r^p_o &= R^2_o + A^2_o \cdot \bar{u}^p_2 \\
    R^2_o &= R^1_o + R^2_1 = r^a_1 - r^a_2\\
    A^2_o &= \begin{bmatrix} \cos(\theta^2_o) & -\sin(\theta^2_o) \\ \sin(\theta^2_o) & \cos(\theta^2_o)\end{bmatrix} \\
    \theta^2_o &= \theta^1_o + \theta^2_1 \\
\end{aligned}$$

则P点的速度可以表示为：
$$\begin{aligned} 
    \dot{r^P_o} &= \dot{R^2_o} + \dot{A^2_o} \cdot \bar{u^p_2} + A^2_o \cdot \dot{\bar{u^p_2}} \\
    &= \dot{R^2_o} + A^2_o \cdot \bar{u^p_2}\dot{\theta^2_o} \\
\end{aligned}$$
