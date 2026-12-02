function [avgTP, avgFP, stdTP, stdFP] =  cross_validation(X, y, F_fold, valid_ratio, params)
%CROSS_VALIDATION Implementation of F-fold cross-validation for kNN algorithm.
%
%   input -----------------------------------------------------------------
%
%       o X         : (N x M), a data set with M samples each being of dimension N.
%                           each column corresponds to a datapoint
%       o y         : (1 x M), a vector with labels y \in {1,2} corresponding to X.
%       o F_fold    : (int), the number of folds of cross-validation to compute.
%       o valid_ratio  : (double), Training/Testing Ratio.
%       o params : struct array containing the parameters of the KNN (k,
%                  d_type and k_range)
%
%   output ----------------------------------------------------------------
%
%       o avgTP  : (1 x K), True Positive Rate computed for each value of k averaged over the number of folds.
%       o avgFP  : (1 x K), False Positive Rate computed for each value of k averaged over the number of folds.
%       o stdTP  : (1 x K), Standard Deviation of True Positive Rate computed for each value of k.
%       o stdFP  : (1 x K), Standard Deviation of False Positive Rate computed for each value of k.
%
%% %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

K = length(params.k_range);
TP_rates = zeros(F_fold, K);
FP_rates = zeros(F_fold, K);

for f = 1:F_fold
    % New random train/test split for each fold
    [X_train, y_train, X_test, y_test] = split_data(X, y, valid_ratio);
    [TP_rates(f,:), FP_rates(f,:)] = knn_ROC(X_train, y_train, X_test, y_test, params);
end

avgTP = mean(TP_rates, 1);
avgFP = mean(FP_rates, 1);
stdTP = std(TP_rates, 0, 1);
stdFP = std(FP_rates, 0, 1);

end
