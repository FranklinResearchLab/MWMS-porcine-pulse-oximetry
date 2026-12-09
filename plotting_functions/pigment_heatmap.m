function [f] = pigment_heatmap(all_data, filter_column, SpO2_column, MI_column, MI3_column)
%PIGMENT_HEATMAP Plots pigment heatmap figure
%   Includes histogram on diagonal, scatter plot on lower triangle, and
%   correlations on upper triangle

% Create figure
f = figure('Color','w','Position',[100 100 900 900]);

% Get Colours
colours = my_ref_colours();

% Filter dataset by PD
all_data2 = all_data(all_data.(filter_column)==1, :); 
all_data2.SpO2 = all_data2.(SpO2_column);
all_data2.Bias = all_data2.SpO2 - all_data2.SaO2;
all_data2.MI = all_data2.(MI_column);
all_data2.MI3 =  all_data2.(MI3_column);

% overall melanin index / bias - aggregate variables
G = groupsummary(all_data2, {'date','location', 'pigment'}, 'mean', {'Bias', 'MI', 'MI3'});
G = renamevars(G, {'mean_Bias', 'mean_MI', 'mean_MI3'}, {'mean_all', 'MI_all', 'MI3_all'});
G = removevars(G, 'GroupCount');

% extract pigment dataset
G_pigment = groupsummary(all_data2, {'date','location', 'pigment'}, 'mean', {'Spectrometer_HighRes_MelaninEstimate_Sheet10_', 'Histology_Area', 'ITA_KM'});
G_pigment = removevars(G_pigment, 'GroupCount');

% join pigment dataset to bias datasets
% G_all = outerjoin(G, G2, 'MergeKeys',true);
G_all = outerjoin(G, G_pigment, 'MergeKeys', true);

% rename columns and reorder
oldVarNames ={'mean_all','MI_all', 'MI3_all','mean_Spectrometer_HighRes_MelaninEstimate_Sheet10_','mean_Histology_Area','mean_ITA_KM'};
newVarNames ={'Bias All','MI', 'MC LUT','Analytical','Histology','KM ITA'};
G_all_renamed = renamevars(G_all, oldVarNames, newVarNames);


% extract columns
data = table2array(G_all_renamed(:, 5:9));
varNames = G_all_renamed.Properties.VariableNames(5:9);

new_order = [ 4, 3, 5,2, 1];
data = data(:, new_order);
varNames = varNames(:, new_order);

pigment_colour_label = strcmp(G_pigment.pigment, 'dark');

% compute correlation coefficients
R = corrcoef(data,'Rows','pairwise');
[nObs,nVars] = size(data);

xmin = min(data);
xmax = max(data);

% compute p values
P = ones(nVars);
for i = 1:nVars
    for j = 1:nVars
        if i ~= j
            [~,P(i,j)] = corr(data(:,i),data(:,j),'Rows','pairwise');
        end
    end
end


% create tiledlayout 
t = tiledlayout(nVars,nVars,'TileSpacing','compact','Padding','compact');
ax = gobjects(nVars,nVars); % collect sub objects

colourKey = {'#FDDCE2', '#8C6249', '#512717'};

for i = 1:nVars
    for j = 1:nVars

        ax(i,j) = nexttile;
        hold on

        if i == j
            % plot histogram on diagonal
            histogram(data(:,i),...
                'NumBins',20,...
                'FaceColor',[0.5 0.5 0.5],...
                'EdgeColor','none',...
                'BinLimits',[xmin(i) xmax(i)]);

            xlim([xmin(i) xmax(i)])
            set(gca,'YTick',[])

            box on

        elseif i > j

            data_light = data(~pigment_colour_label, :);
            data_dark = data(pigment_colour_label, :);

            add_best_fit_line(data(:,j), data(:, i), [min(data(:,j)) max(data(:,j))], colours.gray, '-', 0.7)

            hold on
            scatter(data_light(:,j),data_light(:,i),8,'filled',...
                'MarkerFaceAlpha',0.8,...
                'MarkerEdgeColor', [0 0 0],...
                'LineWidth', 0.2,...
                'MarkerFaceColor',colourKey{1})
            hold on
    
            scatter(data_dark(:,j),data_dark(:,i),8,'filled',...
                'MarkerFaceAlpha',0.8,...
                'MarkerEdgeColor', [0 0 0],...
                'LineWidth', 0.2,...
                'MarkerFaceColor',colourKey{3})
            hold off

            xlim([xmin(j) xmax(j)])
            ylim([xmin(i) xmax(i)])

            set(gca, 'TickDir', 'in')
            box on

        else                
            % shade in correlation heatmap tile on upper triangle
            imagesc(R(i,j))
            axis([0.5 1.5 0.5 1.5])
            axis off

            colormap(slanCM('seismic', 200))

            caxis([-1 1])

            % significance stars
            if P(i,j) < 0.001
                stars = '***';
            elseif P(i,j) < 0.01
                stars = '**';
            elseif P(i,j) < 0.05
                stars = '*';
            else
                stars = '';
            end

            if P(i,j) < 0.05
                fw = 'bold';
            else
                fw = 'normal';
            end

            % readable text color
            if abs(R(i,j)) > 0.5
                tc = 'w';
            else
                tc = 'k';
            end

            text(1,1,{sprintf('%.2f',R(i,j)),stars}, ...
                'HorizontalAlignment','center', ...
                'VerticalAlignment','middle', ...
                'FontWeight',fw, ...
                'FontSize',10, ...
                'Color',tc)
        end

        % Axis label cleanup
        if i ~= nVars
            set(gca,'XTickLabel',[])
        else
            xlabel(varNames{j})
        end

        if j ~= 1
            set(gca,'YTickLabel',[])
        else
            ylabel(varNames{i})
        end

        set(gca,'TickDir','in','FontSize',8)

    end
end


% Global colorbar
cb = colorbar;
cb.Layout.Tile = 'east';
cb.Label.String = 'Correlation';
caxis([-1 1])


nexttile(1)
a = gca;
a.YRuler.TickLabelGapOffset = 11.5;


% Match publication style
f = configure_publication_plot(f, 1);

end

