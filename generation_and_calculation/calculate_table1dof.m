% Codes to calculate the results in Table 1
clear;
results = zeros(4,5);
% The previous DOF is the reciprocal of the total energy input. The new DOF
% after the major revision is the product of the previous DOF and the
% average width of the tube.

% no suffix: without the buffering tube (funnel)
% suffix f: with a buffering tube (funnel)
% Tube B preffix m: tube after mending the radius
tubes = ["fig9a","fig9bm","fig9c","fig9d","fig9e"];
for t = 1:5
    [energy,energy_recp,avg_width,dof_new] = calculate_2d(tubes(t),0.01,1);
    results(1,t) = energy;
    results(2,t) = energy_recp;
    results(3,t) = avg_width;
    results(4,t) = dof_new;
end

% Before the major revision, the speed of the cross section can be 5 m/s
% for t = 1:5
%     [energy,energy_recp,avg_d,dof_new] = calculate_2d(numbers(t),0.01,0.2);
%     results(3,t) = energy;
%     results(4,t) = energy_recp;
% end

rowHeaders = {'energy', '1/E', 'avg_width', 'dof_new'};
colHeaders = {'fig9a', 'fig9bm', 'fig9c', 'fig9d', 'fig9e'};
T = array2table(results, 'RowNames', rowHeaders, 'VariableNames', colHeaders);

disp(T);
writetable(T, 'calculation\calculation_results.xlsx','WriteRowNames',true);