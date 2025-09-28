function [cross_time,id] = get_crosstime(Pcur,p_leader,rs)
% If no agent cross, output -1.
cross_time = -1;
curve_length = p_leader(end,1);
xmax = curve_length + rs;
for i=2:length(Pcur.data(1,1,:))
    % The id of agents that successfully cross the tube
    finish_matrix = Pcur.Data(:,1,i)>xmax;
    % a = (ismember(0,finish_matrix) == 0)
    if ismember(0,finish_matrix) == 0
        cross_time = Pcur.Time(i);
        id = i;
        break;
    end
end
