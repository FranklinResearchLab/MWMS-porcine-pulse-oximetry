function [f] = bland_altman(all_data, filter_column, SpO2_column, best_fit)
%BLAND_ALTMAN Plots Bland-Altman figure

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 
all_data2.SpO2 = all_data2.(SpO2_column);
all_data2.Bias = all_data2.SpO2 - all_data2.SaO2;
all_data2.Mean = (all_data2.SpO2 + all_data2.SaO2)./2;

% Get light and dark subsets
[light_data, dark_data] = split_by_pigment(all_data2);

% Get light and dark colours
colours = my_ref_colours();

% Scatter 
% scatter(light_data.Mean, light_data.Bias, MarkerFaceColor=colours.light_pigment,  MarkerFaceAlpha=0.15, MarkerEdgeColor="none");
% hold on;
% scatter(dark_data.Mean, dark_data.Bias, MarkerFaceColor=colours.dark_pigment,  MarkerFaceAlpha=0.15, MarkerEdgeColor="none");

% scatter(light_data.Mean, light_data.Bias, 10, MarkerFaceColor=colours.light_pigment,  MarkerFaceAlpha=0.35, MarkerEdgeColor="none");
% hold on;
% scatter(dark_data.Mean, dark_data.Bias, 10, MarkerFaceColor=colours.dark_pigment,  MarkerFaceAlpha=0.35, MarkerEdgeColor="none");

% scatter_size = 3;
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
% line_width = 3;
% Add lines of best fit
if best_fit==1
    add_best_fit_line(light_data.Mean, light_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.light_pigment);
    add_best_fit_line(dark_data.Mean, dark_data.Bias, [min(all_data2.SaO2), max(all_data2.SaO2)], colours.dark_pigment);
else
    mean_light_bias = mean(light_data.Bias);
    mean_dark_bias = mean(dark_data.Bias);
    
    % add mean bias lines
    yline(mean_light_bias, 'r-', 'LineWidth', line_width, 'DisplayName', 'Line of Best Fit', 'Color',colours.light_pigment, 'LineStyle', '-'); 
    yline(mean_dark_bias, 'r-', 'LineWidth', line_width, 'DisplayName', 'Line of Best Fit', 'Color',colours.dark_pigment, 'LineStyle', '-'); 


end

hold off

% Match publication style
% f = configure_publication_plot(f);
configure_publication_plot(f,0,0,0, 0, 0, 1, 4.09, 4.09);
% configure_publication_plot(f,0,0,0, 0, 0, 1, 5.8, 5.8);

end

