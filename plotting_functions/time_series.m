function [f] = time_series(all_data, filter_column, SpO2_column, date_name, time_range)
%TIME_SERIES Plots time series figure with SpO2

arguments
    all_data
    filter_column
    SpO2_column
    date_name = datetime("today")
    time_range = [datetime(2021, 10, 31, 15, 30, 0) datetime("tomorrow")]
end

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 
all_data2.SpO2 = all_data2.(SpO2_column);

% Filter by time
all_data2 = all_data2(all_data2.SampleTime > time_range(1), :);
all_data2 = all_data2(all_data2.SampleTime < time_range(2), :);

% Filter by month
if date_name ~= datetime("today")
    all_data2 = all_data2(all_data2.date == date_name, :);
end

% Sort rows
all_data2 = sortrows(all_data2, 'SampleTime');

% Get light and dark subsets
[light_data, dark_data] = split_by_pigment(all_data2);

% Get light and dark colours
colours = my_ref_colours();

% Scatter 
sample_times = light_data.SampleTime - light_data.SampleTime(1);
sample_times.Format = 'm';
s = plot(sample_times, light_data.SpO2, MarkerFaceColor=colours.light_pigment, Marker='o', Color=colours.light_pigment, LineStyle='-');
hold on;

s = plot(sample_times, dark_data.SpO2, MarkerFaceColor=colours.dark_pigment, Marker='o', Color=colours.dark_pigment, LineStyle='-');

s = plot(sample_times, dark_data.SaO2, MarkerFaceColor=colours.gray, Marker='square', Color=colours.gray, LineStyle='-');


xlabel('Time (mins)')
ylabel('SpO_2 / SaO_2 (%)')
ylim([60 100])
ax = gca;


hold off

% Match publication style
% f = configure_publication_plot(f, 0, 1);
configure_publication_plot(f,0,0,0, 0, 0, 1, 8.26, 5.19);

end

