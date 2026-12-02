function [Priors,Mu,Sigma] = maximization_step(X, Pk_x, params)
%MAXIMISATION_STEP Compute the maximization step of the EM algorithm
%   input------------------------------------------------------------------
%       o X         : (N x M), a data set with M samples each being of 
%       o Pk_x      : (K, M) a KxM matrix containing the posterior probabilty
%                     that a k Gaussian is responsible for generating a point
%                     m in the dataset, output of the expectation step
%       o params    : The hyperparameters structure that contains k, the number of Gaussians
%                     and cov_type the coviariance type
%   output ----------------------------------------------------------------
%       o Priors    : (1 x K), the set of updated priors (or mixing weights) for each
%                           k-th Gaussian component
%       o Mu        : (N x K), an NxK matrix corresponding to the updated centroids 
%                           mu = {mu^1,...mu^K}
%       o Sigma     : (N x N x K), an NxNxK matrix corresponding to the
%                   updated Covariance matrices  Sigma = {Sigma^1,...,Sigma^K}
%%

[N, M] = size(X);
Nk = sum(Pk_x, 2)';
Priors = Nk / M;
Mu = (X * Pk_x') ./ Nk;
Sigma = zeros(N, N, params.k);
for k = 1:params.k
    D = X - Mu(:, k);
    S = (Pk_x(k, :) .* D) * D' / Nk(k);
    switch params.cov_type
        case 'diag'
            S = diag(diag(S));
        case 'iso'
            S = trace(S) / N * eye(N);
    end
    Sigma(:, :, k) = S + 1e-5 * eye(N);
end

end
