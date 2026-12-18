function [f] = ITALb_gradient(pigment_info)
%ITALB_GRADIENT Visualizes skin pigmentation measurements in CIELAB space.
%   Generates a background colour gradient representing the Individual
%   Typology Angle (ITA) across L* and b* values. Overlays measured
%   skin-tone samples, distinguished by pigmentation group.
%
%   Inputs:
%       pigment_info - Table containing skin-tone measurements.
%
%   Output:
%       f            - Handle to the generated MATLAB figure.
%
%   Data requirements:
%       pigment_info must contain:
%           L_                 - CIELAB lightness (L*) measurements.
%           b_                 - CIELAB blue-yellow (b*) measurements.
%           pigment            - Pigmentation group labels.
%           SpectrometerLabel  - Sample identifier displayed in
%                                 interactive data tips.
%
%   Notes:
%       ITA is calculated across the background using:
%           ITA = atan2d(L* - 50, b*)
%
%       The background colour map is an illustrative visualization of ITA,
%       rather than a direct representation of measured skin colour.
%
%       Samples are plotted as triangles (light pigmentation) and
%       squares (dark pigmentation).
%       Interactive data tips display the SpectrometerLabel.

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% pigment_info.Dark = ~contains(pigment_info.SpectrometerLabel, 'Light');
pigment_info.Dark = ~contains(pigment_info.pigment, 'light');

start_deg = [180, 41, -30];
end_deg = [41, -30, -90];
colourKey = {'#EEDBCA', '#8C6249', '#512717'};

centre_y = 50;
r = 90;

for i = 1:3
    x = [0, r * cosd(start_deg(i)), r * cosd(end_deg(i)), 0];
    y = [centre_y, centre_y+r * sind(start_deg(i)), centre_y+r * sind(end_deg(i)), centre_y];
    
    % Plot and shade the wedge
    hold on
    rgbColor = sscanf(colourKey{i}(2:end), '%2x%2x%2x', [1 3]) / 255;
    hold off
end

% Shade with colours inspired by LAB space
L = linspace(0,100,500);
b = linspace(0,100,500);
[B,LL] = meshgrid(b,L);

% Fixed a* value (neutral axis)
aStar = 10;

% Calculate ITA
ITA = atan2d(LL-50,B);

% Reference skin-tone shades sampled approximately
% Ordered from dark to very light
skinColors = [
    0.24 0.13 0.10   % Darkest
    0.40 0.24 0.17   
    0.60 0.39 0.27   
    0.73 0.52 0.38   
    0.82 0.65 0.50   
    0.89 0.75 0.61   
    0.93 0.82 0.70   % Lightest
];

% Map shades smoothly across the ITA range
nColors = 256;
colorPositions = linspace(-30, 75, size(skinColors,1));
queryPositions = linspace(-30, 75, nColors);

skinMap = interp1(colorPositions, skinColors, ...
                  queryPositions, 'pchip');

% Plot continuous ITA gradient
imagesc(b, L, ITA);
set(gca,'YDir','normal');
colormap(skinMap);
clim([-30 75]);

hold on
% Scatter light points
s = scatter(pigment_info{pigment_info.Dark~=1, "b_"}, pigment_info{pigment_info.Dark~=1, "L_"},'white', 'filled', '^', 'MarkerEdgeColor','black');
% Add tooltips to display month and location information
dtRows = [dataTipTextRow("SpectrometerLabel", pigment_info{pigment_info.Dark~=1, "SpectrometerLabel"})];
s.DataTipTemplate.DataTipRows(end+1:end+1) = dtRows;

% Scatter dark points
s = scatter(pigment_info{pigment_info.Dark==1, "b_"}, pigment_info{pigment_info.Dark==1, "L_"},'black', 'filled', 's', 'MarkerEdgeColor','white');
% Add tooltips to display month and location information
dtRows = [dataTipTextRow("SpectrometerLabel", pigment_info{pigment_info.Dark==1, "SpectrometerLabel"})];
s.DataTipTemplate.DataTipRows(end+1:end+1) = dtRows;

hold off

xlabel('Blue to Yellow (b*)')
ylabel('Luminance (L*)')

xlim([0 15])
ylim([0 80]) 

% Match publication style
configure_publication_plot(f,0,0,0, 0, 0, 1, 2.92, 4.56);

end

