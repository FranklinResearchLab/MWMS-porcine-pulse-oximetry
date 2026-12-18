function [light_data, dark_data] = split_by_pigment(all_data)
%SPLIT_BY_PIGMENT Splits a table into light- and dark-pigmented rows.
%   [light_data, dark_data] = SPLIT_BY_PIGMENT(all_data) returns the rows
%   of all_data whose pigment value is "light" and "dark", respectively.
%
%   Inputs:
%       all_data   - Table containing a pigment column (string, cellstr
%                    or categorical) with values "light" or "dark".
%
%   Outputs:
%       light_data - Rows with pigment == "light".
%       dark_data  - Rows with pigment == "dark".
%
%   Notes:
%       Matching is exact and case-sensitive. Rows with any other
%       pigment value are excluded from both outputs. Row order is
%       preserved.

pigment = all_data.pigment;
light_mask = pigment == "light";
dark_mask  = pigment == "dark";

light_data = all_data(light_mask, :);
dark_data = all_data(dark_mask, :);

end

