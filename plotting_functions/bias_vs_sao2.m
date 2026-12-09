function [f] = bias_vs_sao2(all_data, filter_column, SpO2_column, best_fit)
%BIAS_VS_SAO2 Plots Bias vs SaO2 figure
%   Includes line of best fit or mean bias line based on best_fit flag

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

% Scatter 
% scatter(light_data.SaO2, light_data.Bias, MarkerFaceColor=colours.light_pigment,  MarkerFaceAlpha=0.15, MarkerEdgeColor="none");
% hold on;
% scatter(dark_data.SaO2, dark_data.Bias, MarkerFaceColor=colours.dark_pigment,  MarkerFaceAlpha=0.15, MarkerEdgeColor="none");

scatter_size = 10;%3;
scatter(dark_data.SaO2, dark_data.Bias,scatter_size, MarkerEdgeColor=colours.dark_pigment, MarkerEdgeAlpha=0.5);
hold on;
scatter(light_data.SaO2, light_data.Bias, scatter_size, MarkerEdgeColor=colours.light_pigment,  MarkerEdgeAlpha=0.5);


ylabel('Bias (%)')
xlabel('SaO_2 (%)')

ylim([-20 20])
xlim([65 100])

% Add lines of best fit
if best_fit==1
    add_best_fit_line(light_data.SaO2, light_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.light_pigment, '-', 2);
    add_best_fit_line(dark_data.SaO2, dark_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.dark_pigment,'-', 2);
else
    mean_light_bias = mean(light_data.Bias);
    mean_dark_bias = mean(dark_data.Bias);
    
    % add mean bias lines
    yline(mean_light_bias, 'r-', 'LineWidth', 2, 'DisplayName', 'Line of Best Fit', 'Color',colours.light_pigment, 'LineStyle', '--'); 
    yline(mean_dark_bias, 'r-', 'LineWidth', 2, 'DisplayName', 'Line of Best Fit', 'Color',colours.dark_pigment, 'LineStyle', '--'); 


end

hold off

% Match publication style
% f = configure_publication_plot(f);

% yticklabels({})
% xticklabels({})


configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);
% configure_publication_plot(f,0,0,0, 0, 0, 1, 5.8, 5.8);
% configure_publication_plot(f,0,0,0, 0, 0, 1, 7, 7);


end

