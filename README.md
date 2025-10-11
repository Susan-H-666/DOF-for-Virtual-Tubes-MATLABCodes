# DOF for Virtual Tubes
Reference paper "A Degree of Flowability for Virtual Tubes" at https://www.sciencedirect.com/science/article/pii/S0921889025002052.

The code files contain two part, one part is in the folder `generation and calculation`, another is in the folder `simulation`.

Folder `generation and calculation` contains codes to draw scheme plot for virtual tubes and calculate the DOF results in Table I.
Enter the folder `generation and calculation`, and run matlab files `draw_fig2.m`, `draw_fig4_field.m`, `draw_fig8.m`, `draw_fig9.m` ... to draw corresponding figures. Run matlab file `calculate_table1dof.m` to calculate the results in Table 1 in the paper. Run `calculate_table1dof.m` to obtain the results in Table I.

Folder `simulation` contains codes to obtain simulation results in Table I. The codes and Simulink files in the folder `simulation` is based on the reference codes for paper "Distributed control for a robotic swarm to pass through a curve virtual tube, Robotics and Autonomous Systems", which is available at: https://www.sciencedirect.com/science/article/pii/S0921889023000076. The codes for the paper is available at https://gitee.com/rfly_buaa/control-within-virtual-tubes/tree/master/curved-virtual-tube.

Before running the file `simulationMain.m`, modified parameter `fig` in the file to decide which tube in Fig. 9 to simulate, and get the snapshots and the trajectory plot. Run `simulation_manytimes.m` to run the simulations for the five tubes in Fig. 9 in the paper. You can decide how many times for each tube to run the simulations and obtain the results in an Excel file.

Folder `draw scatter plot` contains the codes to visualize the results of simulations, i.e., Fig. 14 in the paper. First copy the file `calculation_results.xlsx` in folder `generation and calculation\calculation` and the Excel result file in `simulation` folder into the `draw scatter plot` folder. Then, change the file names in `scatter_fit.m` and get a plot just like Fig. 14 in the Paper. Note that the simulations has randomness and the plot is not completely the same as that in the paper.
