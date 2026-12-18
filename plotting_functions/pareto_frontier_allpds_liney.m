function [f] = pareto_frontier_allpds_liney(metric_tbl_all, PDNum, addCB, fullNames, histories)
%PARETO_FRONTIER_ALLPDS_LINEY Plots Pareto frontiers for all PDs.
%   Generates a combined plot of ARMS versus Differential_Error for
%   four photodetector configurations (PDs).
%
%   Each PD is represented by a distinct colour and marker shape.
%   Points along each frontier are coloured according to their
%   sequential position in the feature-selection process.
%
%   Inputs:
%       metric_tbl_all - Table containing performance metrics for
%                        all PDs and feature-selection iterations.
%       PDNum          - PD number used to select feature-selection
%                        history when generating colourbar labels.
%       addCB          - Logical flag indicating whether to add a
%                        labelled colourbar.
%       fullNames      - Array of full feature names used for
%                        colourbar labels.
%       histories      - Cell array containing feature-selection
%                        histories for each PD.
%
%   Output:
%       f              - Handle to the generated MATLAB figure.
%
%   Data requirements:
%       metric_tbl_all must contain:
%           PD                - Photodetector identifier.
%           ARMS              - Root mean square error metric.
%           Differential_Error - Difference in error between
%                                 pigmentation groups.
%
%       Each PD must have six ordered feature-selection iterations.
%
%   Dependencies:
%       my_ref_colours, configure_publication_plot.
%
%   Notes:
%       All four PDs are displayed in the same figure.
%       When addCB is enabled, the colourbar labels describe the
%       features included at each stage of feature selection.

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

shapes = {'o', 'diamond', '^', 'p'};

% Define starting color (e.g., light yellow: [1.0, 1.0, 0.6])
start_color = [1.0, 1.0, 1.0]; 

colour_key = {[212, 94, 0], [0, 157, 115], [86, 179, 232], [203, 121, 166]};

% Plot metrics
for i=1:4
    metric_tbl_4 = metric_tbl_all(metric_tbl_all.PD==i, :);
    end_color = colour_key{i}./255;

    % Linearly interpolate each RGB channel
    r = linspace(start_color(1), end_color(1), 6)';
    g = linspace(start_color(2), end_color(2), 6)';
    b = linspace(start_color(3), end_color(3), 6)';

    % Combine into an Nx3 colormap matrix
    custom_map = [r, g, b];
    
    plot(metric_tbl_4.ARMS, metric_tbl_4.Differential_Error, 'Color',[end_color, 0.5], 'LineWidth',2)
    hold on
    scatter(metric_tbl_4.ARMS(1:6), metric_tbl_4.Differential_Error(1:6), [], custom_map(1:6,:), 'filled', MarkerEdgeColor='black', Marker=shapes{i})
end

hold off


yticklabels({})
xticklabels({})
xticks(4:0.5:5.5)
yticks(-0.5:0.5:3)

% Match publication style
configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);

% Include labelled colourbar
if addCB
    cb = colorbar;
    set( cb, 'YDir', 'reverse' );

    % Calculate the edges of the limits, then shift by half a step
    c_limits = cb.Limits;
    step = (c_limits(2) - c_limits(1)) / 6;
    cb.Ticks = linspace(c_limits(1) + step/2, c_limits(2) - step/2, 6);

    fullNames2 = fullNames;
    idx = strlength(fullNames2)==6;

    fullNames2(idx) = extractBefore(fullNames2(idx), strlength(fullNames2(idx)) - 1);
    fullNames2 = replace(fullNames2, "_", " ");
    fullNames2 = replace(fullNames2, "DCratio", "DC Ratio");
    fullNames2 = replace(fullNames2, "PIratio", "PI Ratio");

    % Apply the labels
    history = histories{PDNum};
    for i=1:6
        if i==1
            tickL = {fullNames2(logical(history.In(1,:)))};
        else
            tickL{end+1} = strcat('terms above \newlineand', {' '}, fullNames2(logical(history.In(i,:)-history.In(i-1,:))));
        end
    end
    cb.TickLabels = tickL;
    cb.TickLength = 0;
end

end

