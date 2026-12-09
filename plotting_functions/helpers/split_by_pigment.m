function [light_data, dark_data] = split_by_pigment(all_data)
%SPLIT_BY_PIGMENT Split dataset by pigment
%   Creates light and dark masks and returns two tables
pigment = all_data.pigment;
light_mask = pigment == "light";
dark_mask  = pigment == "dark";

light_data = all_data(light_mask, :);
dark_data = all_data(dark_mask, :);

end

