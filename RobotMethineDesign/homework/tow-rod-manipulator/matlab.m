%% init
close all; clear; clc;

syms theta1_o theta2_o;
syms v_P_x;
syms t;
syms r11 r12 r21 r22;


% // %% O点
% // R1 = [r11;r12];
% // A1 = [cos(theta1_o), -sin(theta1_o); sin(theta1_o), cos(theta1_o)];
% // u1_o = [-29/2;0];
% // u1_a = [29/2;0];
% // r1o = R1 + A1*u1_o;
% // r1a = R1 + A1*u1_a;
% // r1o = R1 + A1 *u1_o;
% // r1a = R1 + A1 *u1_a;
% // fun1 = r1o - [0;0];
% 
% // %% A点
% // R2 = R1 + [r21;r22];
% // A2 = [cos(theta2_o), -sin(theta2_o); sin(theta2_o), cos(theta2_o)];
% // u2_a = [-26/2;0];
% // u2_p = [26/2;0];
% // r2a = R2 + A2*u2_a;
% // r2p = R2 + A2*u2_p;
% // fun2 = r1a - r2a;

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
