function [f] = configure_publication_plot(f, wide, time_series, short_wide, short_wide_half, wide_tall, custom, dim_w, dim_h)
%CONFIGURE_PUBLICATION_PLOT Applies publication figure size and fonts.
%   f = CONFIGURE_PUBLICATION_PLOT(f) sets figure f to the default
%   single-panel size (4.1 x 3.45 cm), turns on the axes box, and sets
%   all text to Helvetica 7 pt.
%
%   f = CONFIGURE_PUBLICATION_PLOT(f, wide, time_series, short_wide,
%   short_wide_half, wide_tall, custom, dim_w, dim_h) selects a preset
%   size instead. If more than one flag is true, the first one in the
%   order listed is used.
%
%   Inputs:
%       f               - Figure handle. Must be the current figure.
%       wide            - (Optional) 17.03 x 9.19 cm.
%       time_series     - (Optional) 12.34 x 5.19 cm.
%       short_wide      - (Optional) 17.03 x 4.19 cm.
%       short_wide_half - (Optional) 8.52 x 4.19 cm.
%       wide_tall       - (Optional) 17.03 x 14 cm.
%       custom          - (Optional) dim_w x dim_h cm.
%       dim_w, dim_h    - (Optional) Width and height in cm used when
%                         custom is true. Default 4.
%
%   Output:
%       f               - The formatted figure handle.
%
%   Notes:
%       Sizes are width x height of the figure window, set through
%       f.Position in centimetres (window placed at 5, 5 cm).
%       Fonts and the box are applied using gcf and gca, so f must be
%       the current figure. The box is applied to the current axes only
%       and is skipped for heatmap charts.
%       Font settings apply to every object with font properties and
%       override any earlier font sizes.

arguments
    f matlab.ui.Figure
    wide = 0
    time_series = 0
    short_wide = 0
    short_wide_half = 0
    wide_tall = 0
    custom = 0
    dim_w = 4
    dim_h = 4
end

f.Units = 'centimeters';
if wide
    f.Position = [5 5 17.03 9.19];
elseif time_series
    f.Position = [5 5 12.34 5.19];
elseif short_wide
    f.Position = [5 5 17.03 4.19];
elseif short_wide_half
    f.Position = [5 5 8.52 4.19];
elseif wide_tall
    f.Position = [5 5 17.03 14]; 
elseif custom
    f.Position = [5 5 dim_w dim_h]; 
else
    f.Position = [5 5 4.1 3.45];

end

if ~  isa(gca,'matlab.graphics.chart.HeatmapChart')
box on
end

% Find all objects with a FontName or FontSize property in the current figure
hText = findall(gcf, '-property', 'FontName');
set(hText, 'FontName', 'Helvetica');

hSize = findall(gcf, '-property', 'FontSize');

set(hSize, 'FontSize', 7);

end

