function [f] = mi_boxes_by_individual(all_data, filter_column, MI_column)
%MI_BOXES_BY_INDIVIDUAL Plots MI distributions by subject/location
%   Generates box plots of the specified Melanin Index (MI) for
%   light- and dark-pigmented measurements, grouped by subject,
%   measurement location, and date.
%
%   Measurements are filtered using the specified inclusion column.
%   Subject/location groups are ordered according to their mean MI
%   for dark-pigmented measurements.
%
%   Inputs:
%       all_data      - Table containing MI measurements, SaO2,
%                       pigmentation, subject/location, and date data.
%       filter_column - Name of the column used to select measurements.
%       MI_column     - Name of the column containing the MI values
%                       to plot.
%
%   Output:
%       f             - Handle to the generated MATLAB figure.
%
%   Data requirements:
%       all_data must contain:
%           SaO2       - Reference arterial oxygen saturation.
%           ITA_KM     - ITA value used for pigmentation categorization.
%           pigment    - Light/dark pigmentation group.
%           location   - Measurement location.
%           date       - Measurement date.
%           [filter_column] - Measurement inclusion indicator.
%           [MI_column]     - MI values.
%
%   Notes:
%       The plotted MI values are grouped by location and date.
%       Groups are ordered by ascending mean MI for dark-pigmented
%       measurements.

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 
all_data2.MI = all_data2.(MI_column);

% Bin SaO2 values
edges = [64, 70, 75,80,85,90,95,101];
values = [1, 2, 3, 4, 5, 6, 7];
value_mapping = ["65-70%", "70-75%", "75-80%", "80-85%", "85-90%", "90-95%", "95-100%"];
map = dictionary(values, value_mapping);
all_data2.binnedSaO2 = discretize(all_data2.SaO2, edges, values);
all_data2.binnedLabels = map(all_data2.binnedSaO2);

colourKey = [245, 191, 245; 140, 98, 73]./255;

just_locations = groupsummary(all_data2(strcmp(all_data2.pigment, 'dark'),:), {'date','location', 'pigment'}, 'mean', {'MI'});
just_locations.identifiers = strcat(just_locations.location, string(just_locations.date));
just_locations = sortrows(just_locations, "mean_MI", "ascend");

b = boxchart(categorical(strcat(all_data2.location, string(all_data2.date)), just_locations.identifiers),all_data2.MI,GroupByColor=categorical(all_data2.pigment, ["light", "dark"]), Orientation='vertical');
b(1).BoxFaceColor = colourKey(1,:);
b(2).BoxFaceColor = colourKey(2,:);

b(1).MarkerColor = colourKey(1,:);
b(2).MarkerColor = colourKey(2,:);

b(1).MarkerSize = 3;
b(2).MarkerSize = 3;

xticklabels({})

xlabel('Subject/Location')
ylabel('MI (a.u.)')

% Match publication style
f = configure_publication_plot(f, 0, 0, 0, 0, 0, 1, 5.8, 3.55);

end

