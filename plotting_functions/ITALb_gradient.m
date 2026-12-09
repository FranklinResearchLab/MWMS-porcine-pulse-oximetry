function [f] = ITALb_gradient(pigment_info)
%ITALb Plots L* vs. b* with shaded background
%   Shows data split by pigment group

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
    % fill(x, y, rgbColor, 'FaceAlpha', 0.7, 'LineStyle','none');
    hold off
end

% with colours inspired by LAB space
% global b L  RGB ITA
% image(b,L,RGB);
% set(gca,'YDir','normal');
% Reference skin-tone shades sampled approximately from your image
% Ordered from dark to very light

L = linspace(0,100,500);
b = linspace(0,100,500);
[B,LL] = meshgrid(b,L);

% Fixed a* value (neutral axis)
aStar = 10;

% Calculate ITA
ITA = atan2d(LL-50,B);

skinColors = [
    0.24 0.13 0.10   % Dark brown
    0.40 0.24 0.17   % Brown
    0.60 0.39 0.27   % Medium brown
    0.73 0.52 0.38   % Tan
    0.82 0.65 0.50   % Light tan
    0.89 0.75 0.61   % Beige
    0.93 0.82 0.70   % Light peach
];

% Map shades smoothly across the ITA range
nColors = 256;
colorPositions = linspace(-30, 75, size(skinColors,1));
queryPositions = linspace(-30, 75, nColors);

skinMap = interp1(colorPositions, skinColors, ...
                  queryPositions, 'pchip');

% Plot continuous ITA gradient
% figure('Color','w');
imagesc(b, L, ITA);
set(gca,'YDir','normal');
colormap(skinMap);
clim([-30 75]);

hold on
% scatter([5, 10, 12], [35, 55, 67],'black', 'filled', '^')
s = scatter(pigment_info{pigment_info.Dark~=1, "b_"}, pigment_info{pigment_info.Dark~=1, "L_"},'white', 'filled', '^', 'MarkerEdgeColor','black');
% Add tooltips to display month and location information
dtRows = [dataTipTextRow("SpectrometerLabel", pigment_info{pigment_info.Dark~=1, "SpectrometerLabel"})];
s.DataTipTemplate.DataTipRows(end+1:end+1) = dtRows;

s = scatter(pigment_info{pigment_info.Dark==1, "b_"}, pigment_info{pigment_info.Dark==1, "L_"},'black', 'filled', 's', 'MarkerEdgeColor','white');
dtRows = [dataTipTextRow("SpectrometerLabel", pigment_info{pigment_info.Dark==1, "SpectrometerLabel"})];
s.DataTipTemplate.DataTipRows(end+1:end+1) = dtRows;


% contour(B,LL,ITA,levels,'k','LineWidth',1.2);

hold off
% axis equal

xlabel('Blue to Yellow (b*)')
ylabel('Luminance (L*)')

xlim([0 15])
ylim([0 80]) % 30 80
% configure_publication_plot(f,0,0,0, 0, 0, 1, 3.44, 6.26);
% configure_publication_plot(f,0,0,0, 0, 0, 1, 2.92, 6.1);
configure_publication_plot(f,0,0,0, 0, 0, 1, 2.92, 4.56);
% configure_publication_plot(f,0,0,0, 0, 0, 1, 2.92, 4.76);

end

