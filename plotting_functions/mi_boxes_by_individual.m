function [f] = mi_boxes_by_individual(all_data, filter_column, MI_column)

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 
all_data2.MI = all_data2.(MI_column);

% bin SaO2 values
edges = [64, 70, 75,80,85,90,95,101];
values = [1, 2, 3, 4, 5, 6, 7];
value_mapping = ["65-70%", "70-75%", "75-80%", "80-85%", "85-90%", "90-95%", "95-100%"];
map = dictionary(values, value_mapping);
all_data2.binnedSaO2 = discretize(all_data2.SaO2, edges, values);
all_data2.binnedLabels = map(all_data2.binnedSaO2);

% add colour info to table
all_data2(all_data2.ITA_KM>41, 'pigment_group') = repmat({'light'},height(all_data2(all_data2.ITA_KM>41, :)),1);
all_data2(all_data2.ITA_KM>-30 & all_data2.ITA_KM<41, 'pigment_group') =  repmat({'medium'},height(all_data2(all_data2.ITA_KM>-30 & all_data2.ITA_KM<41, :)),1);
all_data2(all_data2.ITA_KM<-30, 'pigment_group') = repmat({'dark'},height(all_data2(all_data2.ITA_KM<-30, :)),1);

colourKey = [245, 191, 245; 140, 98, 73; 81, 39, 23]./255;

just_locations = groupsummary(all_data2(strcmp(all_data2.pigment, 'dark'),:), {'date','location', 'pigment'}, 'mean', {'MI'});
just_locations.identifiers = strcat(just_locations.location, string(just_locations.date));
just_locations = sortrows(just_locations, "mean_MI", "ascend");
% just_locations = sortrows(just_locations, "mean_MI", "descend");


b = boxchart(categorical(strcat(all_data2.location, string(all_data2.date)), just_locations.identifiers),all_data2.MI,GroupByColor=categorical(all_data2.pigment, ["light", "dark"]), Orientation='vertical');
% b = boxchart(categorical(all_data2.binnedLabels),all_data2.MI,GroupByColor=categorical(all_data2.pigment_group, ["light", "medium", "dark"]));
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

