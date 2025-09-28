function DrawFinalN20(Pcur,p_leader,p_left,p_right,N,rs,xPos_list)
figure(1)
set(0,'defaultfigurecolor','w')
for i=2:10:length(Pcur.data(1,1,:))   
    hold on;
    axis equal;
    for j=1:N
        plot(p_leader(:,1),p_leader(:,2),'k--','Linewidth',0.5);
        plot(p_left(:,1),p_left(:,2),'k','Linewidth',1);
        plot(p_right(:,1),p_right(:,2),'k','Linewidth',1);
        % Plot the 20 dots (Before Major Revision)
        % if j>=1 && j<=5
        %     fill_r(Pcur.data(j,1:2,i),rs,'#4DBEEE',1);
        % elseif j>=6 && j<=10
        %     fill_r(Pcur.data(j,1:2,i),rs,'#77AC30',1);
        % elseif j>=11 && j<=15
        %     fill_r(Pcur.data(j,1:2,i),rs,'#7E2F8E',1);
        % elseif j>=16 && j<=20
        %     fill_r(Pcur.data(j,1:2,i),rs,'#EDB120',1);
        % end

        % Plot all the dots (After Major Revision)
        % fill_r(Pcur.data(j,1:2,i),rs,'#EDB120',1);
        if xPos_list(j) > 5
            fill_rnew(Pcur.data(j,1:2,i),rs,'#6699FF',1,1);
        else
            fill_rnew(Pcur.data(j,1:2,i),rs,'#FF99CC',1,1);
        end
    end
    xlim([0,80]);
    ylim([-10,10]);
    xlabel('$x$/m','Interpreter','latex');
    ylabel('$y$/m','Interpreter','latex');
    set(gca,'FontSize',11,'Fontname', 'Times New Roman');
    pause(0.001);
    hold off
    plot(0,0);
end