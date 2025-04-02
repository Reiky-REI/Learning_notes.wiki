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
    r^p_2 &= R^2_o + A^2_o \cdot \bar{u}^p_2 \\
    \bar{u^p_2} &= \begin{bmatrix} \frac{26}{2} \\ 0 \end{bmatrix} \\
\end{aligned}$$

## 杆件1
$$\begin{aligned}
    r^p_o &= R^1_o + A^1_o \cdot \bar{u}^p_1 \\
    R^1_o &= \begin{bmatrix} r^1_1 \\ r^1_2\end{bmatrix} \\
    A^1_o &= \begin{bmatrix} \cos(\theta^1_o) & -\sin(\theta^1_o) \\ \sin(\theta^1_o) & \cos(\theta^1_o)\end{bmatrix} 
\end{aligned}$$ 

## 杆件2
$$\begin{aligned}
    r^p_o &= R^2_o + A^2_o \cdot \bar{u}^p_2 \\
    % R^2_o &= R^1_o + R^2_1 = r^a_1 - r^a_2\\
    R^2_o &= \begin{bmatrix}r^2_1\\r^2_2\end{bmatrix}\\
    A^2_o &= \begin{bmatrix} \cos(\theta^2_o) & -\sin(\theta^2_o) \\ \sin(\theta^2_o) & \cos(\theta^2_o)\end{bmatrix} \\
    \theta^2_o &= \theta^1_o + \theta^2_1 \\
\end{aligned}$$

则P点的速度可以表示为：
$$\begin{aligned} 
    \dot{r^P_o} &= \dot{R^2_o} + \dot{A^2_o} \cdot \bar{u^p_2} + A^2_o \cdot \dot{\bar{u^p_2}} \\
    &= \dot{R^2_o} + A^2_o \cdot \bar{u^p_2}\dot{\theta^2_o} \\
\end{aligned}$$

# 轨迹方程：
1. 初始（t=0）位置
$$\begin{aligned}
    \theta^1_o &= 115\degree \\
    \theta^2_o &= 62\degree \\
    r^P_o|_{t=0} &= \begin{bmatrix} 0 \\ 49 \end{bmatrix} \\
\end{aligned}$$
2. 末端P点运动轨迹
$$
r^P_o|_{t} =\begin{bmatrix}v^P_x t + 0 \\v^P_x t \tan(15\degree)+ 49
\end{bmatrix} 
$$

则求解代码：
```matlab
%% init
close all; clear; clc;

syms theta1_o theta2_o real;
syms v_P_x real;
syms t real;

%% O点
R1 = [r11;r12];
A1 = [cos(theta1_o), -sin(theta1_o); sin(theta1_o), cos(theta1_o)];
u1_o = [-29/2;0];
u1_a = [29/2;0];
r1o = R1 + A1*u1_o;
r1a = R1 + A1*u1_a;
r1o = R1 + A1 *u1_o;
r1a = R1 + A1 *u1_a;
fun1 = r1o - [0;0];

%% A点
R2 = R1 + [r21;r22];
A2 = [cos(theta2_o), -sin(theta2_o); sin(theta2_o), cos(theta2_o)];
u2_a = [-26/2;0];
u2_p = [26/2;0];
r2a = R2 + A2*u2_a;
r2p = R2 + A2*u2_p;
fun2 = r1a - r2a;

v_P_x = 0.5;
t = 0:0.1:10;
nuber = length(t);


for i = 1:nuber
    % 轨迹方程
    r2pt = [v_P_x*t(i); v_P_x*t(i)*tan(15*pi/180)+49];

    % 末端P点运动轨迹
    fun21 = r2p - r2pt;
    fun = [fun1; fun2; fun21];
    res = solve(fun);
end
plot(t, res.theta1_o, 'r', t, res.theta2_o, 'b')
xlabel('t(s)')
ylabel('theta(degree)')
title('theta1_o and theta2_o')

```
