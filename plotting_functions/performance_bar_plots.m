
function f = performance_bar_plots(means, ciLower, ciUpper)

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

    if strcmp(metric,'RMSE')

        % ylabel(ax,'RMSE');

        % text(ax,-0.08,1.02,'h', ...
        %     'Units','normalized', ...
        %     'FontWeight','bold');

    else

        % ylabel(ax,'Differential Error');

        yline(ax,0,'k-', ...
            'LineWidth',0.7);
        % 
        % text(ax,-0.08,1.02,'i', ...
        %     'Units','normalized', ...
        %     'FontWeight','bold');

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
