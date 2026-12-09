function [f] = pareto_frontier_multispatial(metric_tbl_all, PDNum, addCB, fullNames, histories)

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Scatter
metric_tbl_4 = metric_tbl_all(metric_tbl_all.PD==PDNum, :);
colour_mat = colormap((slanCM('purples', 6)));
colour_list = [1 2 3 4 5 6 ];
scatter(metric_tbl_4.ARMS, metric_tbl_4.Differential_Error, [], colour_list, 'filled', MarkerEdgeColor='black', Marker='square')

% xlabel("ARMS")
% ylabel("Differential Bias")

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

