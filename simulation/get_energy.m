function energy = get_energy(Pcur,p_leader,N,rs,M,mu)
energy = 0;
dm = M/N;
len_sim = length(Pcur.data(1,1,:));
curve_length = p_leader(end,1);
xmax = curve_length + rs;
% Calculate the time intervals
dt = zeros(1,len_sim-2);
for j = 3:len_sim
    dt(j-2) = Pcur.Time(j)-Pcur.Time(j-1);
end

for k = 1:N % The agent loop
    for j=2:len_sim
        % The time id for the agent to successfully cross the tube
        if Pcur.Data(k,1,j)>xmax
            time_id = j; % At time j the agent passes the tube
            % Uncomment for inspection.
            % time = Pcur.Time(j);
            break;
        end
    end

    len_sim_k = time_id-1;
    p_position = reshape(Pcur.Data(k,:,2:time_id),[2,len_sim_k]);
    p_velocity = zeros(2,len_sim_k-1);
    p_speed = zeros(2,len_sim_k-1);
    p_acceleration = zeros(2,len_sim_k-2);
    p_rforce = zeros(2,len_sim_k-2);
    p_dwork = zeros(1,len_sim_k-2);
    dp = zeros(2,len_sim-1);
    for i = 1:len_sim_k-1
        dp(:,i) = p_position(:,i+1)-p_position(:,i);
        p_velocity(:,i) = (p_position(:,i+1) - p_position(:,i))./ dt(i);
        p_speed(:,i) = norm(p_velocity(:,i)) * [1,1];
        %         p_velocity_norm(:,i,k) = sqrt(p_velocity(1,i,k)^2 +...
        %             p_velocity(2,i,k)^2)*[1;1];
    end

    % uncomment for inspection
    % disp([p_speed(1),p_speed(end)]);

    for i = 1:len_sim_k-2
        p_acceleration(:,i) = (p_velocity(:,i+1) - p_velocity(:,i))./dt(i);
        % uncomment for inspection
        % a = p_acceleration(:,i);
        
        % Force to overcome resistance
        p_rforce(:,i) = dm*mu*p_speed(:,i).*p_velocity(:,i);
        % p_dwork(i) = dot(p_force(:,i),p_velocity(:,i)*dt(i));
        p_dwork(i) = dot(p_rforce(:,i),dp(:,i));
    end
    total_work_k = sum(p_dwork,'all') + ...
        1/2*dm*((p_speed(end))^2-p_speed(1)^2);
    % total_work_k = 1/2*dm*((p_speed(end))^2-p_speed(1)^2);
    energy = energy+total_work_k;
end

