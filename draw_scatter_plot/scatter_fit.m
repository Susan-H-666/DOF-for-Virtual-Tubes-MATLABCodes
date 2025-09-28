clear
%% Retrieve the data of the results of simulation
% x axis--DOF
% y axis--mean of the average crossing time
% The data of all simulations--x, y
% The mean of all simulations--x1, y1

% Data used for the paper
% x1 = [0.200050013 0.242098045 0.149818328 0.158572358 0.173404009];
% y1 = [33.0909	29.66206	36.11464	33.85354	35.5416];
% load time_dof.mat
% x = time_dof(:,1);
% y = time_dof(:,2);

% Change the calculation result file here
cal_results = readtable('calculation_results.xlsx','ReadRowNames',true);
x1 = cal_results{'dof_new', :};

x = cell(length(x1),0);
y = cell(length(x1),0);
y1 = zeros(1,length(x1));
for i = 1:length(x1)
    % Change the simulation result file here
    sim_results = readtable('results2.xlsx','Sheet',i);
    avg_crosstime = sim_results.('avg_crosstime');
    xi = repmat(x1(i),1,length(avg_crosstime));
    x{i} = xi;
    y{i} = avg_crosstime';
    y1(i) = mean(avg_crosstime);
end

x = cell2mat(x);
y = cell2mat(y);

%% Plot the scatter dots of the results of simulation
c = y-29;
labels = {'Tube A', 'Tube B', 'Tube C', 'Tube D', 'Tube E'};

hold on
% Set the colorbar
colormap(gca,'summer');
cb = colorbar('eastoutside');
set(cb,'YTick',0:1:10);
set(cb,'YTickLabel',{'29','30','31','32','33','34','35','36','37','38',...
    '39'})
set(cb,'Limits',[0,10])

q1 = scatter(x,y,25, c, 'filled');
q2 = scatter(x1,y1,50,'filled');

%% Plot a fitted straight line
p = polyfit(x1, y1, 1);
y2 = polyval(p, x1);
q3 = plot(x1, y2,'--','Color','#CC3300','LineWidth',1);

% The fitted results
% x2 = linspace(0.15,0.242,1000);
% y2 = -60.194*x2 + 44.815;
% q3 = plot(x2,y2,'--','Color','#CC3300','LineWidth',1);

%% Format
xlim([0.14,0.26]);
box on
legend([q1,q2,q3],'Average crossing time of each simulation','Mean of average crossing time',...
    'Trend line')
xlabel('DOF calculated with $v_{\rm c} = 1 \rm m/s$ ($\mathrm{m \cdot J^{-1}}$)', Interpreter='latex');
ylabel('Average crossing time (s)');

for i = 1:length(x1)
text(x1(i)+0.002, y1(i), labels{i},"FontName", 'Times New Roman');
end
set(gca,'FontName','Times New Roman','FontSize',10);
x1
y1