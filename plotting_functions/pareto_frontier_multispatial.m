function [f] = pareto_frontier_multispatial(metric_tbl_all, PDNum, addCB, fullNames, histories)
%PARETO_FRONTIER_MULTISPATIAL Plots the Pareto frontier for multi-PD model.
%   Generates a scatter plot of ARMS versus Differential_Error for
%   a multiple photodetector configuration (PD).
%
%   Each point represents a feature-selection iteration, with colour
%   indicating its position in the feature-selection process.
%
%   Inputs:
%       metric_tbl_all - Table containing performance metrics for
%                        all PDs and feature-selection iterations.
%       PDNum          - PD number to plot.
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
%           PD                 - Photodetector identifier.
%           ARMS               - Root mean square error metric.
%           Differential_Error - Difference in error between
%                                  pigmentation groups.
%
%       The selected PD must contain six ordered iterations.
%
%   Dependencies:
%       slanCM, configure_publication_plot.
%
%   Notes:
%       Only measurements corresponding to PDNum are plotted.
%       When addCB is enabled, colourbar labels describe the features
%       included at each stage of feature selection.

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Scatter
metric_tbl_4 = metric_tbl_all(metric_tbl_all.PD==PDNum, :);
colour_mat = colormap((slanCM('purples', 6)));
colour_list = [1 2 3 4 5 6 ];
scatter(metric_tbl_4.ARMS, metric_tbl_4.Differential_Error, [], colour_list, 'filled', MarkerEdgeColor='black', Marker='square')

colormap(colour_mat);

hold off

yticklabels({})
xticklabels({})
xticks(3.5:0.5:5.5)
yticks(-0.5:0.5:3)

% Match publication style
configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);

% Make a copy with a labelled colourbar
if addCB
    cb = colorbar;
    set( cb, 'YDir', 'reverse' );

    % Calculate the edges of the limits, then shift by half a step
    c_limits = cb.Limits;
    step = (c_limits(2) - c_limits(1)) / 6;
    cb.Ticks = linspace(c_limits(1) + step/2, c_limits(2) - step/2, 6);

    fullNames2 = fullNames;
    % idx = startsWith(fullnames2, "PI ");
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
    cb.TickLabels = tickL;%{'A \newlineyes', 'B', 'C', 'D', 'E', 'F'};
    cb.TickLength = 0;
end

end

