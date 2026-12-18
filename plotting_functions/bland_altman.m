function [f] = bland_altman(all_data, filter_column, SpO2_column, best_fit)
%BLAND_ALTMAN Generates a Bland-Altman plot comparing SpO2 and SaO2.
%   Plots the difference between estimated SpO2 and reference SaO2
%   against their mean, with measurements distinguished by
%   pigmentation group.
%
%   The overall mean bias and limits of agreement (mean bias +/- 1.96
%   standard deviations) are shown as horizontal reference lines.
%
%   Inputs:
%       all_data      - Table containing reference SaO2, pigment
%                       information, and SpO2 predictions.
%       filter_column - Name of the column used to select measurements.
%       SpO2_column   - Name of the column containing SpO2 predictions.
%       best_fit      - Controls additional pigment-specific lines:
%                       1 - Linear best-fit lines.
%                       0 - Mean bias lines.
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
%       Difference = SpO2 - SaO2.
%       Mean = (SpO2 + SaO2) / 2.
%       Limits of agreement are calculated using the overall dataset,
%       rather than separately for each pigmentation group.

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 

% Calculate bias and mean
all_data2.SpO2 = all_data2.(SpO2_column);
all_data2.Bias = all_data2.SpO2 - all_data2.SaO2;
all_data2.Mean = (all_data2.SpO2 + all_data2.SaO2)./2;

% Get light and dark subsets
[light_data, dark_data] = split_by_pigment(all_data2);

% Get light and dark colours
colours = my_ref_colours();

% Scatter relevant data
scatter_size = 10;
scatter(dark_data.Mean, dark_data.Bias,scatter_size, MarkerEdgeColor=colours.dark_pigment, MarkerEdgeAlpha=0.5);
hold on;
scatter(light_data.Mean, light_data.Bias, scatter_size, MarkerEdgeColor=colours.light_pigment,  MarkerEdgeAlpha=0.5);


ylabel('SpO_2 - SaO_2 (%)')
xlabel('Mean SpO_2 & SaO_2 (%)')

ylim([-20 20])

yline(mean(all_data2.Bias), '-', 'LineWidth', 2, 'Color','black');
yline(mean(all_data2.Bias)+1.96*std(all_data2.Bias),':', 'LineWidth', 2, 'Color','black');
yline(mean(all_data2.Bias)-1.96*std(all_data2.Bias),':', 'LineWidth', 2, 'Color','black');

disp(strcat(string(mean(all_data2.Bias)), ' / ', string(std(all_data2.Bias))))

line_width = 2;

% Add lines to plot
if best_fit==1
    % Add line of best fit
    add_best_fit_line(light_data.Mean, light_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.light_pigment);
    add_best_fit_line(dark_data.Mean, dark_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.dark_pigment);
else
    mean_light_bias = mean(light_data.Bias);
    mean_dark_bias = mean(dark_data.Bias);
    
    % Add mean bias lines
    yline(mean_light_bias, 'r-', 'LineWidth', line_width, 'DisplayName', 'Line of Best Fit', 'Color',colours.light_pigment, 'LineStyle', '-'); 
    yline(mean_dark_bias, 'r-', 'LineWidth', line_width, 'DisplayName', 'Line of Best Fit', 'Color',colours.dark_pigment, 'LineStyle', '-'); 


end

hold off

% Match publication style
configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);

end

