clc
clear
close all
syms r11 r12 a1 L1 r21 r22 a2 L2 r31 r32 a3 L3
syms a0 b0 v t a
a1=pi/2;a=13/180*pi;a0=0;b0=0.025;
L1=0.009;L2=0.013;L3=0.016;v=0.001;
t=0;
t_m=0:1:30;
nn=length(t_m);
%
for ii=1:nn
t=t_m(ii)
% %O点
R1=[r11;r12];
A1=[cos(a1) -sin(a1);sin(a1) cos(a1)];
u1_o=[-0.5*L1;0];
u1_a=[0.5*L1;0];
r1o=R1+A1*u1_o;
r1a=R1+A1*u1_a;
fun1=r1o-[0;0];
%A点
R2=[r21;r22];
A2=[cos(a2) -sin(a2);sin(a2) cos(a2)];
u2_a=[-0.5*L2;0];
r2a=R2+A2*u2_a;
fun2=r1a-r2a;
% %B点
u2_b=[0.5*L2;0];
r2b=R2+A2*u2_b;
R3=[r31;r32];
A3=[cos(a3) -sin(a3);sin(a3) cos(a3)];
u3_b=[-0.5*L3;0];
r3b=R3+A3*u3_b;
fun32=r2b-r3b;
%轨迹
u3_p=[0.5*L3;0];
r3p=R3+A3*u3_p;
r3pt=[v*t+a0;v*t*tan(a)+b0];%末端运动轨迹
fun31=r3p-r3pt;%轨迹约束方程
fun3=[fun32;fun31];
fun=[fun1;fun2;fun3];
res=solve(fun)
%
r11_m(ii)=double(res.r11(1));
r12_m(ii)=double(res.r12(1));
r21_m(ii)=double(res.r21(1));
r22_m(ii)=double(res.r22(1));
a2_m(ii)=double(res.a2(1))*180/pi;
r31_m(ii)=double(res.r31(1));
r32_m(ii)=double(res.r32(1));
a3_m(ii)=double(res.a3(1))*180/pi;
end
a2_m(end)
a3_m(end)
plot(t_m,a2_m);
plot(t_m,a3_m);
xlabel('{\it{t}}/s')