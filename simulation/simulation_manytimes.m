% The code is based on the codes of paper "Distributed control for a
% robotic swarm to pass through a curve virtual tube, Robotics and
% Autonomous Systems"
% For 50 or more robots (20240925)
% Simulation many times for each tube to get the average results

% Change the tubes to simulate and the result file name here
tubes = {'fig9af', 'fig9bf', 'fig9cf', 'fig9df', 'fig9ef'};
filename = 'results5.xlsx';
simu_times = 10;

for tubenum = 1:length(tubes)
    clearvars -except tubes tubenum filename simu_times

    titles = ["cross_time", "input_energy", "avg_crosstime",...
        "avg_total_crosstime", "minimum_dis"];
    writematrix(titles,filename,'sheet',tubenum,'WriteMode','overwritesheet');

    for simu_time = 1:simu_times

        global N v_max rs ra UAV_Initial v_min

        % Change the following to decide which tube in Fig.9 to simulate
        % tube = 'fig9bf';
        tube = tubes{tubenum};
        N=50;
        v_max=2;
        v_min=1;
        rs=0.3; % Safety radius
        ra=0.6; % Avoidance radius
        ts=0.001;

        % New random positions (20240920)
        width = 10;
        height = 15;
        % The largest number of the circles produced
        circleNumber = 300;
        draw_rc = 0.5;
        % Record the coordinate and the radius of each circle
        paras = zeros(circleNumber, 3);
        num = 0;
        draw_num = 0;
        xPos_list = zeros(N,1);
        yPos_list = zeros(N,1);
        while num < circleNumber
            num = num + 1;
            % Set the radius of the circle
            r = draw_rc;
            % Choose a random coordinate in an area
            xPos = rand*(width-2*r) + r;
            yPos = rand*(height-2*r) + r - height/2;
            % Record the coordinate and the radius
            paras(num,:) = [xPos, yPos, r];
            % Make sure that the circles are not tangent or intersecting
            % each others
            if num > 1
                % Calculate the distance between the new circle and the old
                x_s = paras(1:num - 1, 1);
                y_s = paras(1:num - 1, 2);
                r_s = paras(1:num - 1, 3);
                dist1 = sqrt((xPos - x_s).^2 + (yPos - y_s).^2);
                dist2 = abs(r + r_s);
                % If the new circle meets the requirements, record it
                if all(dist1 > dist2) && draw_num < N
                    draw_num = draw_num + 1;
                    xPos_list(draw_num,1) = xPos;
                    yPos_list(draw_num,1) = yPos;
                else
                    r = draw_rc;
                    xPos = rand*(width-2*r) + r;
                    yPos = rand*(height-2*r) + r - height/2;
                    paras(num,:) = [xPos,yPos,r];
                    % Set the maximum number of loops
                    temp = 0;
                    maxTry = 300;
                    while any(dist1 <= dist2) && temp < maxTry
                        temp = temp + 1;
                        dist1 = sqrt((xPos - x_s).^2 + (yPos - y_s).^2);
                        dist2 = abs(r + r_s);
                    end
                    if all(dist1 > dist2) && draw_num < N
                        draw_num = draw_num + 1;
                        xPos_list(draw_num,1) = xPos;
                        yPos_list(draw_num,1) = yPos;
                    end
                end
            end
        end

        UAV_PInit = [xPos_list yPos_list];

        % (20250509) Define the vline outside Simulink
        UAV_VInit=zeros(N,2);
        v_line = zeros(N,1);
        for i=1:N
            if UAV_PInit(i,1) <= 5
                v_line(i) = 1/4*(v_max-v_min)*rand(1,1) + (3*v_max+v_min)/4;
            else
                v_line(i) = 1/4*(v_max-v_min)*rand(1,1) + v_min;
            end
        end

        UAV_Initial=[UAV_PInit(:,1);UAV_PInit(:,2);UAV_VInit(:,1);UAV_VInit(:,2)];

        load(['tubes\',tube,'.mat']);
        p_leader=generator_curve.';
        p_left=bound_0.';
        p_right=bound_pi.';

        sim("CurveTube.slx")

        [cross_time,id] = get_crosstime(Pcur,p_leader,rs);
        minimum_dis = min(disUAVs.Data(2:end));
        % plot_trajectory(p_leader, p_left, p_right, Pcur, N);

        % If all the robots cross the virtual tube, save the results
        results = zeros(1,5);
        if cross_time ~= -1
            input_energy = get_energy(Pcur,p_leader,N,rs,10,0.5);
            [avg_crosstime,avg_total_crosstime,crosstime_list,...
                total_crosstime_list] = get_avg_crosstime(Pcur,p_leader,rs,N);
            avg_crosstime
            avg_total_crosstime

            % save(['simulation_result\result_',tube,'.mat']);
            results = [cross_time,input_energy,avg_crosstime,...
                avg_total_crosstime, minimum_dis];
        end
        % write_place = ['A',num2str(1 + simulation_time)];
        % writematrix(results,'results3.xlsx','sheet',5,'Range',write_place);
        writematrix(results,filename,'sheet',tubenum,'WriteMode','append')
    end
end
