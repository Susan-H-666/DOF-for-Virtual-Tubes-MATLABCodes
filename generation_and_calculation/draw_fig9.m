%% Codes for generating Fig 9 (new version after the major revision)
clear
%% A
[bound_0, bound_pi, generator_curve] = generate_2d("fig9a",0.01);
% load("2d_tube.mat");
% load("generation/fig9a.mat");
leap = round(size(generator_curve,2)/10);

subplot(2,3,1);
hold on
% Plot original tube
p01 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',1.5);
p02 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',1.5);
p03 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',1.5);

for q = 1:leap:size(generator_curve,2)
    p04 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1);
end

xlim manual
ylim manual
axis equal
xlim([0 40]);
ylim([-10 10]);
xticklabels({});
title('Tube A');
set(gca,'FontName','Times New Roman','FontSize',10);

%% B
% Plot modified boundaries first
[bound_0, bound_pi, ~] = generate_2d("fig9bm",0.01);
% load("2d_tube.mat");
subplot(2,3,2);
hold on
p7 = plot(bound_0(1,:),bound_0(2,:),':',...
    'Color','k','LineWidth',1.5);
p8 = plot(bound_pi(1,:),bound_pi(2,:),':',...
    'Color','k','LineWidth',1.5);

% Then plot original tube
[bound_0, bound_pi, generator_curve] = generate_2d("fig9b",0.01);
% load("2d_tube.mat");
% load("generation/fig9b.mat");
leap = round(size(generator_curve,2)/10);

p11 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',1.5);
p12 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',1.5);
p13 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',1.5);

for q = 1:leap:size(generator_curve,2)
    p14 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1);
end
axis equal
xlim manual
ylim manual
xlim([0 40]);
ylim([-10 10]);
xticklabels({});
yticklabels({});
% legend([p1,p2,p4,p5,p7],'Generating curve','Boundaries',...
%     'Cross sections','Buffer tube boundaries','Modified boundaties',...
%     'Location','southeastoutside');
title('Tube B');
set(gca,'FontName','Times New Roman','FontSize',10);


%% C
[bound_0, bound_pi, generator_curve] = generate_2d("fig9c",0.01);
% load("2d_tube.mat");
% load("generation/fig9c.mat");
leap = round(size(generator_curve,2)/10);

subplot(2,3,3);
hold on;
p21 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color',...
    '#009900','LineWidth',1.5);
p22 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',1.5);
p23 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',1.5);

for q = 1:leap:size(generator_curve,2)
    p24 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1);
end
axis equal
xlim manual
ylim manual
xlim([0 40]);
ylim([-10 10]);
yticklabels({});
title('Tube C');
set(gca,'FontName','Times New Roman','FontSize',10);


%% D
[bound_0, bound_pi, generator_curve] = generate_2d("fig9d",0.01);
% load("2d_tube.mat");
% load("generation/fig9d.mat");
leap = round(size(generator_curve,2)/10);

subplot(2,3,4);
hold on;
p31 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',1.5);
p32 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',1.5);
p33 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',1.5);

for q = 1:leap:size(generator_curve,2)
    p34 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1);
end

axis equal
xlim manual
ylim manual
xlim([0 40]);
ylim([-10 10]);
title('Tube D');
set(gca,'FontName','Times New Roman','FontSize',10);


%% E
[bound_0, bound_pi, generator_curve] = generate_2d("fig9e",0.01);
% load("2d_tube.mat");
% load("generation/fig9e.mat");
leap = round(size(generator_curve,2)/10);

subplot(2,3,5);
hold on;
p41 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',1.5);
p42 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',1.5);
p43 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',1.5);

for q = 1:leap:size(generator_curve,2)
    p44 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1);
end

axis equal
xlim manual
ylim manual
xlim([0 40]);
ylim([-10 10]);
yticklabels({});
title('Tube E');
set(gca,'FontName','Times New Roman','FontSize',10);


%% Legend: This subfigure is for legend only
% modified
[bound_0, bound_pi, ~] = generate_2d("fig9bm",0.01);
% load("2d_tube.mat");
% load("generation/fig9bm.mat");

subplot(2,3,6);
p7 = plot(bound_0(1,:),bound_0(2,:),':',...
    'Color','k','LineWidth',1.5);
hold on
p8 = plot(bound_pi(1,:),bound_pi(2,:),':',...
    'Color','k','LineWidth',1.5);

[bound_0, bound_pi, generator_curve] = generate_2d("fig9b",0.01);
% load("2d_tube.mat");
% load("generation/fig9b.mat");
leap = round(size(generator_curve,2)/10);
p1 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',1.5);
p2 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',1.5);
p3 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',1.5);

for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1);
end

p5 = plot(bound_0(1,1:1000),bound_0(2,1:1000),...
    '-','Color','b','LineWidth',1.5);
p6 = plot(bound_pi(1,1:1000),bound_pi(2,1:1000),...
    '-','Color','b','LineWidth',1.5);
axis equal
xlim manual
ylim manual
xlim([100 140]);
ylim([-40 -39]);
axis off
legend([p1,p2,p4,p7],'Generating curve','Boundaries',...
    'Cross sections','Modified boundaries',...
    'location','eastoutside');
set(gca,'FontName','Times New Roman','FontSize',10);