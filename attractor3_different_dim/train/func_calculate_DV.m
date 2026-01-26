function DV=func_calculate_DV(true_trajectory,predicted_trajectory)
% MATLAB Program to calculate Deviation Value (DV) based on cell visit frequencies

% true_trajectory and predicted_trajectory are assumed to be provided as Nx2 matrices,
% where each row represents a point in the form [x, y].
% mx and my represent the total number of cells in the x and y directions.

   mx =10;
   my =10;
    % Define the grid boundaries (assumed to be the same for true and predicted)
    x_min = min([true_trajectory(:, 1); predicted_trajectory(:, 1)]);
    x_max = max([true_trajectory(:, 1); predicted_trajectory(:, 1)]);
    y_min = min([true_trajectory(:, 2); predicted_trajectory(:, 2)]);
    y_max = max([true_trajectory(:, 2); predicted_trajectory(:, 2)]);

    % Define cell size
    cell_width = (x_max - x_min) / mx;
    cell_height = (y_max - y_min) / my;

    % Initialize frequency matrices for true and predicted trajectories
    true_frequency = zeros(mx, my);
    predicted_frequency = zeros(mx, my);

    % Helper function to find the cell index for a given point
    function [cell_x, cell_y] = find_cell(x, y)
        cell_x = min(mx, max(1, ceil((x - x_min) / cell_width)));
        cell_y = min(my, max(1, ceil((y - y_min) / cell_height)));
    end

    % Populate frequency matrix for the true trajectory
    for k = 1:size(true_trajectory, 1)
        [cell_x, cell_y] = find_cell(true_trajectory(k, 1), true_trajectory(k, 2));
        true_frequency(cell_x, cell_y) = true_frequency(cell_x, cell_y) + 1;
        
    end

    % Populate frequency matrix for the predicted trajectory
    for k = 1:size(predicted_trajectory, 1)
        [cell_x, cell_y] = find_cell(predicted_trajectory(k, 1), predicted_trajectory(k, 2));
        predicted_frequency(cell_x, cell_y) = predicted_frequency(cell_x, cell_y) + 1;
    end
  % Normalize frequency matrices
true_frequency = true_frequency / sum(true_frequency(:));
predicted_frequency = predicted_frequency / sum(predicted_frequency(:));
    % Calculate the deviation value (DV)
    DV = 0;
    for i = 1:mx
        for j = 1:my
            DV = DV + sqrt((true_frequency(i, j) - predicted_frequency(i, j))^2);
        end
    end
    if DV<0.05
        DV=2.5;
    end
end


% Example Usage:
% true_trajectory = [0, 0; 1, 1; 2, 2; 3, 3];
% predicted_trajectory = [0, 0.1; 1.1, 0.9; 2.2, 2.1; 3.1, 3.2];
% mx = 10; my = 10;
% DV = calculate_deviation_value(true_trajectory, predicted_trajectory, mx, my);
% fprintf('The Deviation Value is: %.4f\\n', DV);
