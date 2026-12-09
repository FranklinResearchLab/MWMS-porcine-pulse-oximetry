function [f] = sao2_histogram(all_data)
%SAO2_HISTOGRAM Produces histogram of SaO2 values in dataset
f = figure();
colours = my_ref_colours();
histogram(all_data{all_data.Dark==1, 'SaO2'}, 'FaceColor',colours.gray)
xlabel('SaO_2 (%)')
ylabel('Count')

configure_publication_plot(f,0,0,0, 0, 0, 1, 6.23, 5.31);


end

