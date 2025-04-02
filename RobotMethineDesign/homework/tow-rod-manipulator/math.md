# 数学过程
o点(杆1表示)
$$\begin{aligned}
    r^o_1 &= R^1_o + A^1_o \cdot \bar{u}^o_1 \\
    \bar{u^o_1} &= \begin{bmatrix} -\frac{29}{2} \\ 0 \end{bmatrix} 
\end{aligned}$$
a点
- 杆1表示
$$\begin{aligned}
    r^a_1 &= R^1_o + A^1_o \cdot \bar{u}^a_1 \\
    \bar{u^a_1} &= \begin{bmatrix} \frac{29}{2} \\ 0 \end{bmatrix} 
\end{aligned}$$
- 杆2表示
$$\begin{aligned}
    r^a_2 &= R^2_o + A^2_o \cdot \bar{u}^a_2 \\
    \bar{u^a_2} &= \begin{bmatrix} -\frac{26}{2} \\ 0 \end{bmatrix} 
\end{aligned}$$

P点(杆2表示)
$$\begin{aligned}
    r^p_2 &= R^2_o + A^2_o \cdot \bar{u}^p_2 \\
    \bar{u^p_2} &= \begin{bmatrix} \frac{26}{2} \\ 0 \end{bmatrix} 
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
    \theta^2_o &= \theta^1_o + \theta^2_1 
\end{aligned}$$

则P点的速度可以表示为：
$$\begin{aligned} 
    \dot{r^P_o} &= \dot{R^2_o} + \dot{A^2_o} \cdot \bar{u^p_2} + A^2_o \cdot \dot{\bar{u^p_2}} \\
    &= \dot{R^2_o} + A^2_o \cdot \bar{u^p_2}\dot{\theta^2_o} 
\end{aligned}$$

# 轨迹方程：
1. 初始（t=0）位置
$$\begin{aligned}
    \theta^1_o &= 115^\circ \\
    \theta^2_o &= 62^\circ \\
    r^P_o\big|_{t=0} &= \begin{pmatrix} 0 \\ 49 \end{pmatrix}
\end{aligned}$$

2. 末端P点运动轨迹
$$\begin{aligned}
    r^P_o\big|_{t} &= \begin{pmatrix} v^P_x\, t \\ v^P_x\, t\, \tan(15^\circ) + 49 \end{pmatrix}
\end{aligned}$$

则求解代码：
```matlab
%% init
close all; clear; clc;

syms theta1_o theta2_o;
syms v_P_x;
syms t;
syms r11 r12 r21 r22;

%% 杆1
R1_o = [r11;r12];
A1_o = [cos(theta1_o) -sin(theta1_o); sin(theta1_o) cos(theta1_o)];

%% 杆2
R2_o = [r21;r22];
A2_o = [cos(theta2_o) -sin(theta2_o); sin(theta2_o) cos(theta2_o)];

%% O点
uo_1 = [-0.029/2;0];
ro_1 = R1_o + A1_o * uo_1;

%% A点
ua_1 = [0.029/2;0];
ra_1 = R1_o + A1_o * ua_1;
ua_2 = [-0.026/2;0];
ra_2 = R2_o + A2_o * ua_2;

%% P点
uP_2 = [0.026/2;0];
rP_2 = R2_o + A2_o * uP_2;

%% 杆1和基底的约束方程
fun1 = ro_1 - [0;0];  % O点约束方程

%% 杆2和杆1的约束方程
fun2 = ra_1 - ra_2;  % A点约束方程

%% 运动状态定义
v_P_x = 0.001;
t = 0:1:20;
nuber = length(t);

% 添加两个数组保存数值解
theta1_vals = zeros(1, nuber);  % 新增
theta2_vals = zeros(1, nuber);  % 新增

for i = 1:nuber
    % 轨迹方程
    rp_2_t = [v_P_x*t(i); v_P_x*t(i)*tan(15*pi/180)+0.049];

    % 末端P点运动轨迹
    % // fun21 = r2p - r2pt;
    fun3 = rP_2 - rp_2_t;  % 运动轨迹约束方程
    fun = [fun1; fun2; fun3];
    res = solve(fun);
    % 取返回解的首个元素，转换为数值保存
    theta1_vals(i) = double(res.theta1_o(1))*180/pi;  % 修改
    theta2_vals(i) = double(res.theta2_o(1))*180/pi;  % 修改
end

% 用保存好的数值数组进行绘图
plot(t, theta1_vals, 'r', t, theta2_vals, 'b')  % 修改
legend('\theta^1_o','\theta^2_o')  % 新增
xlabel('t(s)')
ylabel('theta degree')
title('\theta^1_o and \theta^2_o')

```
