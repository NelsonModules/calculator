%=============================================================================
function [prefix, parameters, discrete] = ti92ProbabilitySpec(distribution, p1, p2)
  twoParameter = {'Normal', 'Binomial', 'F', 'Gamma', 'Beta', ...
  'Lognormal', 'Weibull', 'Negative binomial', 'Uniform', 'Extreme value'};
  discreteNames = {'Binomial', 'Poisson', 'Geometric', ...
  'Negative binomial', 'Discrete uniform'};
  names = {'Normal', 'Binomial', 'Poisson', 'Student t', 'Chi-square', ...
  'Exponential', 'F', 'Gamma', 'Beta', 'Lognormal', 'Weibull', ...
  'Geometric', 'Negative binomial', 'Uniform', 'Discrete uniform', ...
  'Rayleigh', 'Extreme value'};
  prefixes = {'norm', 'bino', 'poiss', 't', 'chi2', 'exp', 'f', 'gam', ...
  'beta', 'logn', 'wbl', 'geo', 'nbin', 'unif', 'unid', 'rayl', 'ev'};
  index = find(strcmp(distribution, names), 1);
  if isempty(index)
    error('calculator:Ti:probabilityModeUnknownProbabilityDistributionS', 'Unknown probability distribution: %s', distribution);
  end
  prefix = prefixes{index};
  discrete = any(strcmp(distribution, discreteNames));
  if any(strcmp(distribution, twoParameter))
    parameters = {p1, p2};
  else
    parameters = {p1};
  end
end
%=============================================================================
