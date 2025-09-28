function[total_work, energy_reciprocal, avg_width, dof_new] = calculate_2d(tube, dt, vc)
%% Initialization
% The mass of the cross section is set (kg).
mass = 1;
% The number of the infinitesimal elements of the cross section is given;
N = 1000;
% The coefficient of friction
mu = 0.5;

[zero_bound, pi_bound, generator_curve] = generate_2d(tube,dt);

% Plot figure
% Uncomment the following lines to draw the plot for all tubes
figure
plot(generator_curve(1,:),generator_curve(2,:));
hold on
plot(zero_bound(1,:),zero_bound(2,:));
plot(pi_bound(1,:),pi_bound(2,:));
legend('generator curve','bound 0','bound pi');
plot([zero_bound(1,1),pi_bound(1,1)],[zero_bound(2,1),pi_bound(2,1)]);
plot([zero_bound(1,end),pi_bound(1,end)],[zero_bound(2,end),pi_bound(2,end)]);
axis equal



% The mass of each element
dm = mass/(N+1);
% The number of recorded cross sections
num_cs = size(zero_bound, 2);

% Calculate the diamiter and change the friction coefficient
diameter = abs(pi_bound - zero_bound);
mus = zeros(1,num_cs);
norm_diameter = zeros(1,num_cs);
for i = 1:num_cs
    norm_diameter(i) = norm(diameter(:,i));
end
norm_diameter0 = 4;
for i = 1:num_cs
    if norm_diameter(i) >= norm_diameter0*0.9
        mus(i) = mu;
    else
        mus(i) = mu + (1-norm_diameter(i)/norm_diameter0)*0.3;
    end
end

% Initialize the position, velocity, acceleration matrices of each element;
d_position = (pi_bound - zero_bound)./N;
p_position = zeros(2,num_cs,N+1);
p_velocity = zeros(2,num_cs-1,N+1);
p_speed = zeros(2,num_cs-1,N+1);
p_acceleration = zeros(2,num_cs-2,N+1);
p_force = zeros(2,num_cs-2,N+1);
p_dwork = zeros(num_cs-2,N+1);

% If vc = 0.2 m/s.
% dt = dt*5;

if vc ~= 1
    dt = dt / vc;
end


%% Calculation
% Calculate the position of each element
for k = 0:N
    p_position(:,:,k+1) = zero_bound + d_position .* k;
end
% The velocity and speed of each element(1:num_cs-1)
for i = 1:num_cs-1
    p_velocity(:,i,:) = (p_position(:,i+1,:) - p_position(:,i,:))./ dt;
    for k = 1:N+1
        p_speed(:,i,k) = norm(p_velocity(:,i,k)) * [1;1];
    end
end
% The acceleration and external force of each element(1:num_cs-2)
for i = 1:num_cs-2
    p_acceleration(:,i,:) = (p_velocity(:,i+1,:) - p_velocity(:,i,:))./dt;
    p_force(:,i,:) = dm.*p_acceleration(:,i,:) + dm*mu*...
        p_speed(:,i,:).*p_velocity(:,i,:);

    % use a changeable fraction coefficient for the particles (20240913)
    % p_force(:,i,:) = dm.*p_acceleration(:,i,:) + dm*mus(i)*...
    %     p_speed(:,i,:).*p_velocity(:,i,:);

    for k = 1:N+1
        p_dwork(i,k) = dot(p_force(:,i,k),p_velocity(:,i,k)) * dt;
    end
end
total_work = sum(p_dwork,'all');

% Add a term to represent the effect of the change of r
avg_width = mean(norm_diameter);

energy_reciprocal = 1/total_work;
dof_new = avg_width/total_work;


%% Save data
% Uncomment if you want the save all the data
% filename = char(tube);
% save(['calculation\',filename,'.mat']);
% saveas(gcf,['figures\tube_',filename,'.fig']);
