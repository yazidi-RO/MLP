function [cimg, ApList, muList] = compress_image(img, p)
%COMPRESS_IMAGE Compress the image by applying the PCA over each channels 
% independently
%
%   input -----------------------------------------------------------------
%   
%       o img : (height x width x 3), an image of size height x width over RGB channels
%       o p : The number of components to keep during projection 
%
%   output ----------------------------------------------------------------
%
%       o cimg : (p x width x 3) The projection of the image on the eigenvectors
%       o ApList : (p x height x 3) The projection matrices for each channels
%       o muList : (height x 3) The mean vector for each channels

[height, width, nChannels] = size(img);

cimg   = zeros(p, width, nChannels);
ApList = zeros(p, height, nChannels);
muList = zeros(height, nChannels);

for c = 1:nChannels
    X = img(:, :, c);

    [Mu, ~, V, ~] = compute_pca(X);

    [Y, Ap] = project_pca(X, Mu, V, p);

    cimg(:, :, c)   = Y;
    ApList(:, :, c) = Ap;
    muList(:, c)    = Mu;
end

end
