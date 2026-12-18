
function f = performance_bar_plots(means, ciLower, ciUpper)
%PERFORMANCE_BAR_PLOTS Plots model performance metrics with confidence intervals.
%   f = PERFORMANCE_BAR_PLOTS(means, ciLower, ciUpper) generates two bar
%   plots, one for RMSE and one for differential error. Each compares
%   the clinical reference pulse oximeter, four melanin indices/models
%   for each of the four single photodetector configurations (PD 1-4),
%   and the multi-spatial models MS2 and MS3. Each bar shows a mean
%   value with its bootstrapped confidence interval.
%
%   Inputs:
%       means   - Struct of mean metric values with fields 'RMSE' and
%                 'Diff'. Each field is a struct containing:
%                     clinical - Scalar, clinical reference pulse
%                                oximeter result.
%                     PD       - 4x4 matrix; row j is the melanin
%                                index/model (see below), column k is
%                                PD k.
%                     MS2      - Scalar, MS2 result.
%                     MS3      - Scalar, MS3 result.
%       ciLower - Struct with the same layout as means, containing the
%                 lower confidence bounds as absolute values (not
%                 offsets from the mean).
%       ciUpper - Struct with the same layout as means, containing the
%                 upper confidence bounds as absolute values.
%
%   Output:
%       f       - 1x2 array of figure handles: f(1) RMSE,
%                 f(2) differential error.
%
%   Melanin indices/models (rows of the PD matrices, left to right
%   within each PD group):
%       1 - Uncorrected
%       2 - Static DW-MI
%       3 - DW-MI
%       4 - Single PD spectral
%
%   Dependencies:
%       configure_publication_plot.
%
%   Notes:
%       Bars are drawn at fixed x positions: clinical reference at 1,
%       PD 1-4 groups centred at 2.2, 3.4, 4.6 and 5.8, MS2 at 7.0 and
%       MS3 at 8.1. X ticks are placed at these positions.
%       Confidence intervals are computed upstream by bootstrapping and
%       may be asymmetric about the mean.
%       The differential error plot includes a reference line at zero.
%       After formatting, the y-axis limits are widened by 0.3 at each
%       end.

%% Plot parameters

clinicalPos = 1;

% Reduce spacing between PD groups
PDpos = [2.2 3.4 4.6 5.8];

MS2pos = 7.0;
MS3pos = 8.1;

% Tighter spacing between individual bars
offsets = [-0.30 -0.10 0.10 0.30];

% Wider individual bars
barWidth = 0.18;

% Colours
clinicalColor = [13 115 98]./255;

colors = [
    255 193 7;  % Uncorrected
    71 147 214;  % Static DW-MI
    146 201 249;  % DW-MI
    216 27 96;  % Single PD spectral
]./255;

MS2Color = [198 101 212]./256;
MS3Color = [78 55 154]./255;

metrics = {'RMSE','Diff'};

%% Plot each metric

for m = 1:2

    metric = metrics{m};
    aaa = figure('Color','w');
    if m ==1
        f = [aaa];
    else
        f(2) = aaa;
    end
    ax = gca;
    hold(ax,'on');

    %% Clinical reference

    plot_bar_with_ci(ax, ...
        clinicalPos, ...
        means.(metric).clinical, ...
        ciLower.(metric).clinical, ...
        ciUpper.(metric).clinical, ...
        clinicalColor,barWidth);

    %% PD 1-4

    for k = 1:4

        for j = 1:4

            x = PDpos(k) + offsets(j);

            plot_bar_with_ci(ax, ...
                x, ...
                means.(metric).PD(j,k), ...
                ciLower.(metric).PD(j,k), ...
                ciUpper.(metric).PD(j,k), ...
                colors(j,:),barWidth);

        end
    end

    %% MS2

    plot_bar_with_ci(ax, ...
        MS2pos, ...
        means.(metric).MS2, ...
        ciLower.(metric).MS2, ...
        ciUpper.(metric).MS2, ...
        MS2Color,barWidth);


    %% MS3

    plot_bar_with_ci(ax, ...
        MS3pos, ...
        means.(metric).MS3, ...
        ciLower.(metric).MS3, ...
        ciUpper.(metric).MS3, ...
        MS3Color,barWidth);

    %% Axes formatting

    xlim(ax,[0.4 8.6]);


    xticks(ax,[clinicalPos PDpos MS2pos, MS3pos]);


    xlabel(ax,'PD');

    if strcmp(metric,'Diff')

        yline(ax,0,'k-', ...
            'LineWidth',0.7);

    end

    box(ax,'on');

    set(ax, ...
        'TickDir','in', ...
        'Layer','top', ...
        'FontSize',9, ...
        'LineWidth',0.8);

    configure_publication_plot(aaa,0,0,0,0,0,1,8.77,3.48);
    ylims = ylim;
    ylim([ylims(1)-0.3, ylims(2)+0.3]);


end

end


%% Helper function: Bar with asymmetric confidence intervals

function plot_bar_with_ci(ax,x,y,lower,upper,color,barWidth)

    % Bar
    bar(ax,x,y,barWidth, ...
        'FaceColor',color, ...
        'EdgeColor','k', ...
        'LineWidth',0.5);

    % Error bar
    capWidth = barWidth*0.35;

    plot(ax,[x x],[lower upper],'k-', ...
        'LineWidth',0.4);

    % Lower cap
    plot(ax,[x-capWidth x+capWidth], ...
        [lower lower],'k-', ...
        'LineWidth',0.4);

    % Upper cap
    plot(ax,[x-capWidth x+capWidth], ...
        [upper upper],'k-', ...
        'LineWidth',0.4);

end
