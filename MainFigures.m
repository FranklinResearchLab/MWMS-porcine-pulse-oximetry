clearvars
close all

addpath(genpath("plotting_functions"))
addpath(genpath("data"))

load all_data.mat

%% read in Masimo data
mas_data = readtable("masimo_data.csv");
mas_data.date = mas_data.date - years(2000);

% match Masimo data to rest of the dataset to ensure common inclusion
mas_joined = innerjoin(mas_data, all_data);
mas_joined2 = unique(mas_joined(:,1:6));

% format Masimo data to match custom device
mas_joined3 = stack(mas_joined2, {'DarkMasSpO2', 'LightMasSpO2'});
mas_all_data = renamevars(mas_joined3,{'DarkMasSpO2_LightMasSpO2_Indicator', 'DarkMasSpO2_LightMasSpO2'}, {'pigment', 'SpO2'});
mas_all_data.pigment = renamecats(mas_all_data.pigment, {'DarkMasSpO2', 'LightMasSpO2'}, {'dark','light'});
mas_all_data.pigment = cellstr(mas_all_data.pigment);
mas_all_data.include = mas_all_data.SaO2.*0+1;

% add Masimo pigment data
mas_pig = readtable("masimo_pigment.csv");
mas_all_data_pigment = innerjoin(mas_all_data, mas_pig);

mas_all_data_pigment.location = repmat('ear', height(mas_all_data_pigment), 1);
mas_all_data_pigment.location = cellstr(mas_all_data_pigment.location);

%% Figure 2

% b - L vs. b
pigment_info = readtable('pigment_quantification_summary.xlsx'); % this needs to be updated as there is missing data
in_list =contains( string(erase(pigment_info.SpectrometerLabel, "'")), string(unique(all_data.SpectrometerLabel)));
pigment_info = pigment_info(in_list,:);
pigment_labels = unique(all_data(:, ["SpectrometerLabel", "pigment"]));
pigment_info.SpectrometerLabel = erase(pigment_info.SpectrometerLabel, "'");
pigment_info = join(pigment_info, pigment_labels);
ITALb_gradient(pigment_info);

% d - correlations between each pair of pigment metrics
load MC_melanin_estimation.mat
mc_table = struct2table(mc_results);
mc_table = renamevars(mc_table, ["file_name", "melanin"], ["SpectrometerLabel", "MCLUT"]);
mc_table = removevars(mc_table, "r_pearson");
all_data_mc = innerjoin(all_data, mc_table);

A = all_data_mc.DC_4_3./all_data_mc.current_4_3;
B = all_data_mc.DC_6_2./all_data_mc.current_6_2;

all_data_mc.MWMSMI = (A - B) ./ (A + B);

f = pigment_heatmap(all_data_mc, 'PD4', 'SpO2_uncorr_4', 'MWMSMI', 'MCLUT'); 
f.Position = [5 5 15.03 9.19];

f = pigment_heatmap(all_data_mc, 'PD4', 'SpO2_uncorr_4', 'MI_4', 'MCLUT'); 
f.Position = [5 5 15.03 9.19];

% e - MI by subject/location
load all_data_PD4
mi_boxes_by_individual(all_data_PD4, 'PD4', 'MI_4');

%% Figure 3

% a - Masimo time series example
f = time_series(mas_all_data_pigment, 'include', 'SpO2', datetime("25-Apr-0014"), [datetime(2025, 04, 14, 13, 7, 0) datetime(2025, 04, 14, 13, 22, 0)]);

% b - histogram of captured SaO2 values
all_data.Dark = strcmp(all_data.pigment, 'dark');
f = sao2_histogram(all_data);

% c - clinical reference
f = bias_vs_sao2(mas_all_data_pigment, 'include', 'SpO2', 1);
f = bland_altman(mas_all_data_pigment, 'include', 'SpO2', 0);

% d - R
f = bias_vs_sao2(all_data, 'PD4', 'LOSO_linear_Uncorr_4', 1);
f = bland_altman(all_data, 'PD4', 'LOSO_linear_Uncorr_4', 0);

% e - R + MI
f = bias_vs_sao2(all_data, 'PD4', 'LOSO_linear_MI_4', 1);
f = bland_altman(all_data, 'PD4', 'LOSO_linear_MI_4', 0);

% f - R + MWMSMI
f = bias_vs_sao2(all_data, 'PD4', 'LOSO_linear_MWMSMI_4', 1);
f = bland_altman(all_data, 'PD4', 'LOSO_linear_MWMSMI_4', 0);

%% Figure 4

% a - single spectral bias vs sao2
f = bias_vs_sao2(all_data, 'PD4', 'SeqFS4_6', 1);

% b - single spectral liney plot
load single_spatial_metrics
pareto_frontier_allpds_liney(metric_tbl_all(1:end-4, :), 4, 0, fullNames, histories);
hold on
scatter(mas_metrics.ARMS, mas_metrics.Differential_Error, 'filled', '*', SizeData=110, MarkerEdgeColor='black', MarkerFaceColor=[87/256, 172/256, 95/256])
hold off
ylim([-0.7 3.2])
xlim([3.8 5.85])

% c - MS2 bias vs sao2
f = bias_vs_sao2(all_data, 'PD4', 'SeqFSALL_6', 1);

% d - MS2 liney plot
load multi_spatial_metrics
pareto_frontier_multispatial(metric_tbl_all_multispatial(1:end-4, :), 4, 0, fullNames, histories);
hold on
scatter(mas_metrics.ARMS, mas_metrics.Differential_Error, 'filled', '*', SizeData=110, MarkerEdgeColor='black', MarkerFaceColor=[87/256, 172/256, 95/256])
hold off
xlim([3.5 5.85])
ylim([-0.7 3])

% f, g - bar arms and disparate bias
load bar_plot_data
f = performance_bar_plots(means,ciLower,ciUpper);
figure(f(1))
ylim([0, 6.3064])
figure(f(2))
ylim([-1.1763, 4])