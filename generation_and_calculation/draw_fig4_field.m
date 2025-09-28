clc;
clear;
load('density_velocity.mat');

%% Density
leap_x = round(size(p_position,2)/100);
leap_y = round(size(p_position,3)/16);
leap = leap_x * leap_y;
p_position_x = p_position(1,:,:);
p_position_y = p_position(2,:,:);

X0 = p_position_x(:);
Y0 = p_position_y(:);

sizeX = ceil(size(X0,1)/leap);
X = zeros(1,sizeX);
Y = zeros(1,sizeX);
Z = zeros(1,sizeX);

i = 1;
for p = 1:leap_x:size(p_position,2)
    for q = 1:leap_y:size(p_position,3)
        X(i) = p_position(1,p,q);
        Y(i) = p_position(2,p,q);
        i = i+1;
    end
end

% Calculate the density
l_cs = zeros(1, size(bound_0,2));
rho_cs = zeros(1, size(bound_0,2));
rho_p = zeros(size(p_position_x,2), size(p_position_x,3));
for j = 1:size(bound_0,2)
    l_cs(j) = norm(bound_0(:,j) - bound_pi(:,j));
    rho_cs(j) = 1/l_cs(j);
    for k = 1:size(p_position_x,3)
        rho_p(j,k) = rho_cs(j);
    end
end

Z0= rho_p(:);

i = 1;
for p = 1:leap_x:size(p_position,2)
    for q = 1:leap_y:size(p_position,3)
        Z(i) = rho_p(p,q);
        i = i+1;
    end
end

c = linspace(min(rho_cs),max(rho_cs));
scatter3(X0,Y0,Z0,1,Z0);
hold on
% Set colormap
colormap(gca,'sky');
colorbar('southoutside');

%% Velocity
p_position(:,end,:) = [];
leap_x = round(size(p_position,2)/20);
leap_y = round(size(p_position,3)/10);
leap = leap_x * leap_y;
p_position_x = p_position(1,:,:);
X0 = p_position_x(:);

sizeX = ceil(size(X0,1)/leap);
X = zeros(1,sizeX);
Y = zeros(1,sizeX);
U = zeros(1,sizeX);
V = zeros(1,sizeX);
i = 1;
for p = 1:leap_x:size(p_position,2)
    for q = 1:leap_y:size(p_position,3)
        X(i) = p_position(1,p,q);
        Y(i) = p_position(2,p,q);
        U(i) = p_velocity(1,p,q);
        V(i) = p_velocity(2,p,q);
        i = i+1;
    end
end

q3 = quiver3(X,Y,max(rho_cs)*ones(size(X)),U,V,...
    zeros(size(X)),'AutoScaleFactor',0.5,...
    'Color','#003300','LineWidth',0.7);

%% Boundaries
plot3(bound_0(1,:),bound_0(2,:),...
    max(rho_cs)*ones(1,size(bound_0,2)),'-','Color','k','LineWidth',2);
plot3(bound_pi(1,:),bound_pi(2,:),...
    max(rho_cs)*ones(1,size(bound_0,2)),'-','Color','k','LineWidth',2);

legend(q3,'Velocity',"Location","northeast");

view(2);
axis equal
xlim([-0.05 4.05]);
ylim([-1 1.2]);
set(gca,'FontName','Times New Roman','FontSize',12);