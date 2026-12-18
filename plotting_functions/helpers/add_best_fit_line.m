function [] = add_best_fit_line(all_data_x, all_data_y, xlims, line_colour, line_style, line_width)
%ADD_BEST_FIT_LINE Adds a linear least-squares fit line to the current axes.
%   ADD_BEST_FIT_LINE(x, y, xlims, line_colour) fits y = p1*x + p2 by
%   ordinary least squares (polyfit, degree 1) and plots the fitted line
%   from xlims(1) to xlims(2).
%
%   ADD_BEST_FIT_LINE(..., line_style, line_width) also sets the line
%   style (default '-') and line width (default 1).
%
%   Inputs:
%       all_data_x  - Numeric vector of x values (row or column).
%       all_data_y  - Numeric vector of y values, same length as x.
%       xlims       - 1x2 numeric [xmin xmax] range of the drawn line.
%       line_colour - 1x3 RGB colour, values in [0, 1].
%       line_style  - (Optional) Line style, e.g. '-' or '--'.
%       line_width  - (Optional) Line width in points.
%
%   Notes:
%       Plots into the current axes. Call hold on first to keep existing
%       content.
%       All points are pooled; the fit does not account for repeated
%       measurements and is intended for visualization only.
%       NaN values are not removed; any NaN in x or y prevents a valid
%       fit.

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

