function [f] = configure_publication_plot(f, wide, time_series, short_wide, short_wide_half, wide_tall, custom, dim_w, dim_h)
%CONFIGURE_PUBLICATION_PLOT Set publication plot formatting
%   Sets figure size and fonts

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
    % f.Position = [5 5 17.03 11.82];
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
    % f.Position = [5 5 5.19 5.19];
    % f.Position = [5 5 4.1 4.1];
    f.Position = [5 5 4.1 3.45];

end

% f.Position = [5 5 9.06 9.06]; %for slides
% f.Position = [5 5 31 11.25];
% f.Position = [5 5 33 12];

if ~  isa(gca,'matlab.graphics.chart.HeatmapChart')
box on
end

% Find all objects with a FontName or FontSize property in the current figure
hText = findall(gcf, '-property', 'FontName');
set(hText, 'FontName', 'Helvetica');

hSize = findall(gcf, '-property', 'FontSize');
% set(hSize, 'FontSize', 5);

set(hSize, 'FontSize', 7);
% set(hSize, 'FontSize', 18);
% set(hSize, 'FontSize', 12);
% set(hSize, 'FontSize', 12);
% set(hSize, 'FontSize', 14);

end

