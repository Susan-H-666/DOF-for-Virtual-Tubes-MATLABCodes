function [avg_cross_time,avg_total_cross_time,cross_time_list,...
    total_cross_time_list] = get_avg_crosstime(Pcur,p_leader,rs,N)
total_cross_time_list = -1*ones(N,1);
start_time_list = -1*ones(N,1);
curve_length = p_leader(end,1);
xmax = curve_length + rs;
tube_start = 25;
len_sim = length(Pcur.data(1,1,:));
for k = 1:N % The agent loop
    for i=2:len_sim
        % The time id for the agent to reach the start of the designed tube
        if Pcur.Data(k,1,i)>tube_start
            start_time_id = i;
            start_time_list(k) = Pcur.Time(start_time_id);
            break
        end
    end
    for j=2:len_sim
        % The time id for the agent to successfully cross the tube
        if Pcur.Data(k,1,j)>xmax
            time_id = j; % At time j the agent passes the tube
            % The time for the k_th robot to pass through the tube
            total_cross_time_list(k) = Pcur.Time(time_id);
            break;
        end
    end
end
cross_time_list = total_cross_time_list-start_time_list;
avg_cross_time = mean(cross_time_list);
avg_total_cross_time = mean(total_cross_time_list);