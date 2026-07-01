clc; clear; close all;

R = 1;
L = 4;
N = 25;

theta = linspace(0,2*pi,60);

figure; hold on; grid on; axis equal;

% self 
for k = 1:N
    z = linspace(-L/2, L/2, N);
    x = R*cos(theta);
    y = R*sin(theta);
    plot3(x, y, z(k)*ones(size(x)), 'b');
end

%Magnetic field

[x,y,z] = meshgrid(-0.8:0.4:0.8, -0.8:0.4:0.8, -L/2:1:L/2);

Bx = zeros(size(x));
By = zeros(size(y));
Bz = ones(size(z));

quiver3(x,y,z,Bx,By,Bz,0.7,'r','LineWidth',1.5);
%$ normal vector
quiver3(0,0,0, 0,0,2.5, ...
    'Color',[0.6 0 0.8], ... 
    'LineWidth',4);

text(0,0,2.7,'Normal vector n','Color',[0.6 0 0.8]);

%% current vector
for k = 1:6
    ang = k*2*pi/6;
    x1 = R*cos(ang);
    y1 = R*sin(ang);
    x2 = R*cos(ang+0.3);
    y2 = R*sin(ang+0.3);

    quiver3(x1,y1,0,x2-x1,y2-y1,0,'g','LineWidth',2);
end

xlabel('X'); ylabel('Y'); zlabel('Z');
title('Solenoid: B-field (volume) + Normal vector + Current');

view(3);
