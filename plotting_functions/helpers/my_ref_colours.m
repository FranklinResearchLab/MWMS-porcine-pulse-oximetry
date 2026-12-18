function colours = my_ref_colours()
%MY_REF_COLOURS Returns the reference plotting colours.
%   colours = MY_REF_COLOURS() returns a struct of RGB triplets with
%   values in the range [0, 1]:
%       dark_pigment  - Dark-pigmented measurements.
%       light_pigment - Light-pigmented measurements.
%       gray          - Neutral colour (e.g., SaO2, pooled fits).
%
%   Notes:
%       The pigment colours are scaled by 256 rather than 255. This is
%       kept so that colours match the published figures, despite scaling 
%       to the wrong range.

    colours.dark_pigment = [84 50 29]./256;
    colours.light_pigment = [230 174 140]./256;
    colours.gray = [0.5 0.5 0.5];

end
