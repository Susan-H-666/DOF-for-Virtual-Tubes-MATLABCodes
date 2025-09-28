%% Codes for generating Fig 2

%% Fig2a: straight tube with constant radius
[bound_0, bound_pi, generator_curve] = generate_2d("fig2a",0.001);
% load("2d_tube.mat");
% load("generation/fig2a.mat");

% Intervals of the cross sections
leap = round(size(generator_curve,2)/10);
figure
subplot(1,3,1);
hold on;
for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',2);
end
p1 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',2.5);
plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',2.5);
plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',2.5);

axis equal
xlim([0 4]);
ylim([-1 1.5]);
% axis off
legend(p1,'Generating curve','Orientation','horizontal','Location','northoutside');
set(gca,'FontName','Times New Roman','FontSize',12);

%% Fig2b: curving tube with constant radius
[bound_0, bound_pi, generator_curve] = generate_2d("fig2b",0.001);
% load("2d_tube.mat");
% load("generation/fig2b.mat");
leap = round(size(generator_curve,2)/10);

subplot(1,3,2);
hold on;
for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',2);
end
plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',2.5);
p2 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',2.5);
plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',2.5);

axis equal
xlim([-2 2]);
ylim([-1 1.5]);
% axis off
legend(p2,'Boundaries','Orientation','horizontal','Location','northoutside');
set(gca,'FontName','Times New Roman','FontSize',12);

%% Fig2c: straight tube with curveing generator curve
[bound_0, bound_pi, generator_curve] = generate_2d("fig2c",0.001);
% load("2d_tube.mat");
% load("generation/fig2c.mat");
leap = round(size(generator_curve,2)/10);

subplot(1,3,3);
hold on;
for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',2);
end
p1 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',2.5);
p2 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',2.5);
p3 = plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',2.5);
leap = round(size(generator_curve,2)/10);

axis equal
xlim([-2 2]);
ylim([-0.7 1.8]);

legend(p4,'Cross sections','Orientation','horizontal','Location','northoutside');
set(gca,'FontName','Times New Roman','FontSize',12);