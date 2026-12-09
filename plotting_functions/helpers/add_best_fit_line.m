function [] = add_best_fit_line(all_data_x, all_data_y, xlims, line_colour, line_style, line_width)
%ADD_BEST_FIT_LINE Adds best fit line to plot
%   Calculates and plots line of best fit
arguments
    all_data_x (1, :) {mustBeNumeric}
    all_data_y (1, :) {mustBeNumeric}
    xlims (1, 2) {mustBeNumeric}
    line_colour (1, 3) {mustBeNumeric}
    line_style {mustBeText} = '-'
    line_width {mustBeNumeric} = 1

end

coefficients = polyfit(all_data_x, all_data_y, 1); % Calculates best fit line
xFit = linspace(xlims(1), xlims(2), 100); % Creates 100 points for a smooth line
yFit = polyval(coefficients, xFit); % Calculates the corresponding y values
plot(xFit, yFit, 'r-', 'LineWidth', 2, 'DisplayName', 'Line of Best Fit', 'Color', line_colour, 'LineStyle',line_style, 'LineWidth', line_width); % Plots line of best fit

end

