% Codes for plotting Fig 11 (fig 9 Tube A with a funnel (new buffering tube))
[bound_0, bound_pi, generator_curve] = generate_2d("fig9af",0.001);
% load("2d_tube.mat");
% load("generation/fig9af.mat");
leap = round(size(generator_curve,2)/10);
hold on

% Plot the cross section
for q = 1:leap:size(generator_curve,2)
    p4 = plot([bound_0(1,q),bound_pi(1,q)],[bound_0(2,q),bound_pi(2,q)],...
        '--','Color','#0099FF','LineWidth',1.5);
end
% Plot the original tube
p1 = plot(generator_curve(1,:),generator_curve(2,:),'-','Color','#009900',...
    'LineWidth',2);
p2 = plot(bound_0(1,:),bound_0(2,:),'-','Color','#FF0000','LineWidth',2);
plot(bound_pi(1,:),bound_pi(2,:),'-','Color','#FF0000','LineWidth',2);

% Plot the funnel tube
p5 = plot(bound_0(1,1:25000),bound_0(2,1:25000),...
    '-','Color','b','LineWidth',2);
p6 = plot(bound_pi(1,1:25000),bound_pi(2,1:25000),...
    '-','Color','b','LineWidth',2);


axis equal
box on
xlim([0 70]);
ylim([-10 10]);
legend([p1,p2,p4,p5],'Generating curve','Boundaries','Cross sections',...
    'Buffering tube','Orientation','horizontal','Location','northoutside');
set(gca,'FontName','Times New Roman','FontSize',10);