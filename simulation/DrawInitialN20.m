function DrawInitialN20(Pcur,p_leader,p_left,p_right,N,rs,xPos_list)
    axis equal;
    hold on;
    i = 2;
    for j=1:N
        q1 = plot(p_leader(:,1),p_leader(:,2),'k--','Linewidth',0.5);
        q2 = plot(p_left(:,1),p_left(:,2),'k','Linewidth',1);
        q3 = plot(p_right(:,1),p_right(:,2),'k','Linewidth',1);
        if xPos_list(j) > 5
            fill_rnew(Pcur.data(j,1:2,i),rs,'#6699FF',1,0.3);
        else
            fill_rnew(Pcur.data(j,1:2,i),rs,'#FF99CC',1,0.3);
        end
        % Plot the 20 dots (Before Major Revision)
        % if j>=1 && j<=5
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#4DBEEE',1,0.3);
        % elseif j>=6 && j<=10
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#77AC30',1,0.3);
        % elseif j>=11 && j<=15
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#7E2F8E',1,0.3);
        % elseif j>=16 && j<=20
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#EDB120',1,0.3);
        % end
        % fill_r(Pcur.data(j,1:2,i),rs,'#EDB120',1);
    end
    
    i = 5000;
    for j=1:N
        plot(p_leader(:,1),p_leader(:,2),'k--','Linewidth',0.5);
        plot(p_left(:,1),p_left(:,2),'k','Linewidth',1);
        plot(p_right(:,1),p_right(:,2),'k','Linewidth',1);
        if xPos_list(j) > 5
            fill_rnew(Pcur.data(j,1:2,i),rs,'#6699FF',1,0.7);
        else
            fill_rnew(Pcur.data(j,1:2,i),rs,'#FF99CC',1,0.7);
        end
        % Plot the 20 dots (Before Major Revision)
        % if j>=1 && j<=5
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#4DBEEE',1,0.7);
        % elseif j>=6 && j<=10
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#77AC30',1,0.7);
        % elseif j>=11 && j<=15
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#7E2F8E',1,0.7);
        % elseif j>=16 && j<=20
        %     fill_rnew(Pcur.data(j,1:2,i),rs,'#EDB120',1,0.7);
        % end
        % fill_r(Pcur.data(j,1:2,i),rs,'#EDB120',1);
    end

    i = 9980;
    for j=1:N
        plot(p_leader(:,1),p_leader(:,2),'k--','Linewidth',0.5);
        plot(p_left(:,1),p_left(:,2),'k','Linewidth',1);
        plot(p_right(:,1),p_right(:,2),'k','Linewidth',1);
        if xPos_list(j) > 5
            fill_rnew(Pcur.data(j,1:2,i),rs,'#6699FF',1,1);
        else
            fill_rnew(Pcur.data(j,1:2,i),rs,'#FF99CC',1,1);
        end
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
        % fill_r(Pcur.data(j,1:2,i),rs,'#EDB120',1);
    end

    axis equal
    xlim([0,70]);
    ylim([-10,10]);
    xlabel('$x$/m','Interpreter','latex');
    ylabel('$y$/m','Interpreter','latex');
    set(gca,'FontSize',10,'Fontname', 'Times New Roman');
    % plot(0,0);