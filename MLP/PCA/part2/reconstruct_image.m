function [rimg] = reconstruct_image(cimg, ApList, muList)
%RECONSTRUCT_IMAGE Reconstruct the image given the compressed image, the
%projection matrices and mean vectors of each channels
%
%   input -----------------------------------------------------------------
%   
%       o cimg : The compressed image
%       o ApList : List of projection matrices for each independent
%       channels
%       o muList : List of mean vectors for each independent channels
%
%   output ----------------------------------------------------------------
%
%       o rimg : The reconstructed image

height    = size(ApList, 2);
width     = size(cimg, 2);
nChannels = size(cimg, 3);

rimg = zeros(height, width, nChannels);

for c = 1:nChannels
    rimg(:, :, c) = reconstruct_pca(cimg(:, :, c), ApList(:, :, c), muList(:, c));
end

end
