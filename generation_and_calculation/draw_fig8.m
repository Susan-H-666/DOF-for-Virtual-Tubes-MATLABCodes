%% Codes for generating Fig 8
clear
%% fig8a: Shrinking virtual tube
subplot(1,2,1)
[bound_0, bound_pi, generator_curve] = generate_2d("fig8a",0.001);
% load("2d_tube.mat");
% load("generation/fig8a.mat");
leap = round(size(generator_curve,2)/10);
hold on;
for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1.5);
end
p1 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',2);
p2 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',2);
plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',2);
leap = round(size(generator_curve,2)/10);

axis equal
% Comment or uncomment to decide whether to draw the shrinking virtual tube
% once considered. (20250607)
% xlim([-0.05 4.05]);
% ylim([-1.5 1.5]);
xlim([-100 -99]);
ylim([-101.5 -100]);
axis off;
legend([p1,p2],'Generating curve','Boundaries',...
    'Orientation','horizontal','Location','northoutside');
set(gca,'FontName','Times New Roman','FontSize',10);


%% fig8b: Expanding virtual tube
% Plot the unmodified tube first
[bound_0, bound_pi, generator_curve] = generate_2d("fig8b",0.001);
% load("2d_tube.mat");
% load("generation/fig8b.mat");
leap = round(size(generator_curve,2)/10);

subplot(1,2,2)
hold on;
for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1.5);
end
plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',2);
plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',2);
plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',2);

% Plot the modified boundaries
[bound_0, bound_pi, generator_curve] = generate_2d("fig8bm",0.001);
% load("2d_tube.mat");
% load("generation/fig8bm.mat");

p5 = plot(bound_0(1,:),bound_0(2,:),':','Color','k','LineWidth',2.2);
hold on
plot(bound_pi(1,:),bound_pi(2,:),':','Color','k','LineWidth',2.2);

axis equal
xlim([-0.05 4.05]);
ylim([-1.5 1.5]);
axis off
% legend([p1,p2,p4,p5],'Generating curve','Boundaries',...
%     'Cross sections','Modified boundaries');
legend([p4,p5],'Cross sections','Modified boundaries',...
    'Orientation','horizontal','Location','northoutside');
set(gca,'FontName','Times New Roman','FontSize',10);