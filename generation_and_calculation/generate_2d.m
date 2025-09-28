function [bound_0, bound_pi, generator_curve] = generate_2d(tube,dt)
%% Generate the generator curve and radium
% Sampling period
% The time for tube forming is different for each tube
if ismember(tube, ["fig2a", "fig8a", "fig8b", "fig8bm"])
    t_sample = 0:dt:4+dt;
elseif ismember(tube,["fig2b", "fig2c"])
    t_sample = 0:dt:4*pi/3 + dt;
% The virtual tube without a buffering tube
elseif ismember(tube, ["fig9a","fig9b","fig9bm","fig9c"])
    t_sample = 0:dt:40+dt;
elseif ismember(tube,["fig9d","fig9e"])
    t_sample = 0:dt:40*pi/3+dt;
% The virtual tube with a large buffering tube (funnel)
elseif ismember(tube, ["fig9af","fig9bf","fig9bmf","fig9cf"])
    t_sample = 0:dt:40+25+dt;
elseif ismember(tube,["fig9df","fig9ef"])
    t_sample = 0:dt:40*pi/3+25+dt;
% Add a wrong tube name error 
else
    error("Wrong tube name");
end

% Generate the generator curve and radius of 0 and pi
generator_curve = two_d_curve(t_sample, tube);
r0 = two_d_r0(t_sample,generator_curve,tube);
rpi = two_d_rpi(t_sample,generator_curve,tube);
tlength = size(t_sample,2);


%% Initialization
tangent_vector = zeros(2,tlength-1);
% Normal vector without correct direction
normal_vector_ns = zeros(2,tlength-1);
% Normal vector with correct direction
normal_vector = zeros(2,tlength-1);
% Radius of theta = 0 and theta = pi
r0_vector = zeros(2,tlength-1);
rpi_vector = zeros(2,tlength-1);


%% Calculation
% Calculate the tangent vectors and unit normal vectors of the generator
% curve
for i = 1:tlength-1
    tangent_vector(:,i) = generator_curve(:,i+1) - generator_curve(:,i);

    % Unit nomal vectors without correct direction (correct sign)
    if all(tangent_vector(:,i) == 0)
        % In case that two neighbored dots on the generator curve are the
        % same, possible at the switch of two different fuctions
        normal_vector_ns(:,i) = normal_vector_ns(:,i-1);
    else
        normal_vector_ns(:,i) = null(tangent_vector(:,i).');
        % Calculate the sign of the normal vectors by calculating their
        % cross product in 3d space
        sign_vector = cross([tangent_vector(:,i);0],...
            [normal_vector_ns(:,i);0]);
    end
    sign_normal_vector = sign(sign_vector(3));

    % Unit nomal vectors with correct direction (tangent vectors rotate 90
    % degrees counter clock wise)
    normal_vector(:,i) = normal_vector_ns(:,i) * sign_normal_vector;
    r0_vector(:,i) = r0(i).*normal_vector(:,i);
    rpi_vector(:,i) = -rpi(i).*normal_vector(:,i);
end

% Calculate the boundaries
generator_curve(:,end) = [];
bound_0 = generator_curve + r0_vector;
bound_pi = generator_curve + rpi_vector;


%% Plot figure
% Uncomment the following lines to draw the plot for all tubes
% figure
% plot(generator_curve(1,:),generator_curve(2,:));
% hold on
% plot(bound_0(1,:),bound_0(2,:));
% plot(bound_pi(1,:),bound_pi(2,:));
% legend('generator curve','bound 0','bound pi');
% plot([bound_0(1,1),bound_pi(1,1)],[bound_0(2,1),bound_pi(2,1)]);
% plot([bound_0(1,end),bound_pi(1,end)],[bound_0(2,end),bound_pi(2,end)]);
% axis equal


%% Save data
% The defaul filename is the paper's figure number
filename = char(tube);

save('2d_tube.mat','bound_0','bound_pi',...
    "generator_curve",'filename','dt');

%  Uncomment the following codes if you want to save all the data of the tube

% save(['generation\data_',filename,'.mat']);
save("generation\"+tube+".mat","bound_0","bound_pi","generator_curve", "dt")