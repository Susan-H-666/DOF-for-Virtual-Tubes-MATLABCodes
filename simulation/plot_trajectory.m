function plot_trajectory(p_leader, p_left, p_right, Pcur,N)
traj = zeros(length(Pcur.data(1,1,:)),2);
% for j = 1:N
%     for m = 2:length(Pcur.data(1,1,:))
%         traj(j,m,:) = Pcur.data(j,:,m);
%     end
% end
figure(1)
hold on
for j=1:5
    for m = 2:length(Pcur.data(1,1,:))
        traj(m,:) = Pcur.data(j,:,m);
    end
    plot(traj(2:end,1),traj(2:end,2),'Linewidth',2);
end
plot(p_leader(:,1),p_leader(:,2),'k--','Linewidth',1.2);
plot(p_left(:,1),p_left(:,2),'k','Linewidth',1.2);
plot(p_right(:,1),p_right(:,2),'k','Linewidth',1.2);
leg = legend('Number 1', 'Number 2', 'Number 3', 'Number 4', 'Number 5',...
    Orientation='horizontal',Location='northoutside');
leg.ItemTokenSize = [15,18];
axis equal
xlim([0,70]);
ylim([-10,10]);
xlabel('$x$/m','Interpreter','latex');
ylabel('$y$/m','Interpreter','latex');
set(gca,'FontSize',11,'Fontname', 'Times New Roman');