function [f] = pareto_frontier_allpds_liney(metric_tbl_all, PDNum, addCB, fullNames, histories)

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Get ref colours
colours = my_ref_colours();
shapes = {'o', 'diamond', '^', 'p'};

% Define starting color (e.g., light yellow: [1.0, 1.0, 0.6])
start_color = [1.0, 1.0, 1.0]; 

colour_key = {[212, 94, 0], [0, 157, 115], [86, 179, 232], [203, 121, 166]};

% Scatter
for i=1:4
    metric_tbl_4 = metric_tbl_all(metric_tbl_all.PD==i, :);
    end_color = colour_key{i}./255;
    % Linearly interpolate each RGB channel
    r = linspace(start_color(1), end_color(1), 6)';
    g = linspace(start_color(2), end_color(2), 6)';
    b = linspace(start_color(3), end_color(3), 6)';

    % Combine into an Nx3 colormap matrix
    custom_map = [r, g, b];

    % colour_mat = colormap(custom_map);
    % colour_mat = colormap((slanCM('purples', 6)));
    colour_list = [1 2 3 4 5 6 ];
    % plot(metric_tbl_4.ARMS, metric_tbl_4.Differential_Error, 'Color',[0.5, 0.5, 0.5, 0.3], 'LineWidth',2) %[0.5, 0.5, 0.5, 0.3]
    
    plot(metric_tbl_4.ARMS, metric_tbl_4.Differential_Error, 'Color',[end_color, 0.5], 'LineWidth',2) %[0.5, 0.5, 0.5, 0.3]
    hold on
    scatter(metric_tbl_4.ARMS([1:6]), metric_tbl_4.Differential_Error([1:6]), [], custom_map([1:6],:), 'filled', MarkerEdgeColor='black', Marker=shapes{i})
    % scatter(metric_tbl_4.ARMS([1,6]), metric_tbl_4.Differential_Error([1,6]), [], custom_map([1,6],:), 'filled', MarkerEdgeColor='black', Marker=shapes{i})
    % scatter(metric_tbl_4.ARMS, metric_tbl_4.Differential_Error, [], custom_map, 'filled', MarkerEdgeColor='black', Marker=shapes{i})
end

% xlabel("ARMS")
% ylabel("Differential Bias")

% colormap(colour_mat);
% colour_key = ["#D45E00", "#009D73", "#56B3E8", "#CB79A6"];
colour_key = {[212, 94, 0], [0, 157, 115], [86, 179, 232], [203, 121, 166]};

% for i =1:4
%     spec_row = prev_performance_data(strcmp(prev_performance_data.MI,'MI') & strcmp(prev_performance_data.fit,'LOSO')& strcmp(prev_performance_data.model,'linear') &prev_performance_data.PD==i, :);
%     spec_row2 = prev_performance_data(strcmp(prev_performance_data.MI,'uncorr') & strcmp(prev_performance_data.fit,'LOSO')& strcmp(prev_performance_data.model,'linear') &prev_performance_data.PD==PDNum, :);
% 
%     hold on
    % this was plotted before
    % scatter(spec_row.ARMS, spec_row.Differential_Error, 'filled', shapes{i}, SizeData=36, MarkerEdgeColor='black', MarkerFaceColor=((colour_key{i}./255+start_color) ./2));
    
    % scatter(spec_row.ARMS, spec_row.Differential_Error, 'filled', 'square', SizeData=110, MarkerEdgeColor='black', MarkerFaceColor=colour_key(i));
    % scatter(spec_row2.ARMS, spec_row2.Differential_Error, 'filled', '*', SizeData=110, MarkerEdgeColor='black', MarkerFaceColor='green')
% end
hold off

% spec_row = prev_performance_data(strcmp(prev_performance_data.MI,'MI') & strcmp(prev_performance_data.fit,'LOSO')& strcmp(prev_performance_data.model,'linear') &prev_performance_data.PD==PDNum, :);
% spec_row2 = prev_performance_data(strcmp(prev_performance_data.MI,'uncorr') & strcmp(prev_performance_data.fit,'LOSO')& strcmp(prev_performance_data.model,'linear') &prev_performance_data.PD==PDNum, :);
% 
% hold on
% scatter(spec_row.ARMS, spec_row.Differential_Error, 'filled', 'square', SizeData=110, MarkerEdgeColor='black', MarkerFaceColor=[87/256, 172/256, 95/256])
% scatter(spec_row2.ARMS, spec_row2.Differential_Error, 'filled', '*', SizeData=110, MarkerEdgeColor='black', MarkerFaceColor='green')
% 
% hold off


% Match publication style
yticklabels({})
xticklabels({})
xticks(4:0.5:5.5)
yticks(-0.5:0.5:3)



configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);
% f = configure_publication_plot(f, 0,0,0, 0, 0, 1, 5, 5); % size before
% f = configure_publication_plot(f, 0,0,0, 0, 0, 1, 7.5, 7.5);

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

