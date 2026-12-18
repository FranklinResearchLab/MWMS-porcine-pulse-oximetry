function [f] = bias_vs_sao2(all_data, filter_column, SpO2_column, best_fit)
%BIAS_VS_SAO2 Plots SpO2 estimation bias against reference SaO2.
%   Generates a scatter plot of SpO2 - SaO2 versus reference SaO2,
%   with measurements distinguished by pigmentation group.
%
%   Inputs:
%       all_data      - Table containing reference SaO2, pigment
%                       information, and SpO2 predictions.
%       filter_column - Name of a logical/numeric table column used
%                       to select the measurements to include
%                       (e.g., a PD-specific inclusion column).
%       SpO2_column   - Name of the table column containing the SpO2
%                       predictions to evaluate.
%       best_fit      - Controls the lines overlaid on the scatter plot:
%                       1 - Linear best-fit lines for each pigment group.
%                       0 - Mean bias lines for each pigment group.
%
%   Output:
%       f             - Handle to the generated MATLAB figure.
%
%   Data requirements:
%       all_data must contain SaO2, the specified filter and SpO2
%       columns, and the variables required by split_by_pigment().
%
%   Dependencies:
%       split_by_pigment, my_ref_colours, add_best_fit_line,
%       configure_publication_plot.
%
%   Notes:
%       Bias is calculated as SpO2 - SaO2, in percentage points.

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 
all_data2.SpO2 = all_data2.(SpO2_column);
all_data2.Bias = all_data2.SpO2 - all_data2.SaO2;

% Get light and dark subsets
[light_data, dark_data] = split_by_pigment(all_data2);

% Get light and dark colours
colours = my_ref_colours();

% Scatter data
scatter_size = 10;
scatter(dark_data.SaO2, dark_data.Bias,scatter_size, MarkerEdgeColor=colours.dark_pigment, MarkerEdgeAlpha=0.5);
hold on;
scatter(light_data.SaO2, light_data.Bias, scatter_size, MarkerEdgeColor=colours.light_pigment,  MarkerEdgeAlpha=0.5);

ylabel('Bias (%)')
xlabel('SaO_2 (%)')

ylim([-20 20])
xlim([65 100])

% Add lines to plot
if best_fit==1
    % Add best fit lines
    add_best_fit_line(light_data.SaO2, light_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.light_pigment, '-', 2);
    add_best_fit_line(dark_data.SaO2, dark_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.dark_pigment,'-', 2);
else
    mean_light_bias = mean(light_data.Bias);
    mean_dark_bias = mean(dark_data.Bias);
    
    % Add mean bias lines
    yline(mean_light_bias, 'r-', 'LineWidth', 2, 'DisplayName', 'Line of Best Fit', 'Color',colours.light_pigment, 'LineStyle', '--'); 
    yline(mean_dark_bias, 'r-', 'LineWidth', 2, 'DisplayName', 'Line of Best Fit', 'Color',colours.dark_pigment, 'LineStyle', '--'); 
end

hold off

% Match publication style
configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);

end

