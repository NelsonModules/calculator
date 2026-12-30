%=============================================================================
function [result, text] = ti92ZInference(x, y, mode, parameters, alpha)
  x = ti92FiniteSample(x, 'X');
  parameters = parameters(:);
  if strcmp(mode, 'One-sample z')
    if numel(parameters) ~= 2 || ~all(isfinite(parameters)) || parameters(2) <= 0
      error('calculator:Ti:zParametersOneSampleZRequires', 'One-sample z requires Params = [testedMean knownSigma].');
    end
    testedMean = parameters(1);
    standardError = parameters(2) / sqrt(numel(x));
    estimate = mean(x);
    sampleSizes = numel(x);
  else
    y = ti92FiniteSample(y, 'Y');
    if numel(parameters) ~= 2 || ~all(isfinite(parameters)) || any(parameters <= 0)
      error('calculator:Ti:zParametersTwoSampleZRequires', 'Two-sample z requires Params = [knownSigmaX knownSigmaY].');
    end
    testedMean = 0;
    estimate = mean(x) - mean(y);
    standardError = sqrt(parameters(1)^2 / numel(x) + ...
    parameters(2)^2 / numel(y));
    sampleSizes = [numel(x) numel(y)];
  end
  z = (estimate - testedMean) / standardError;
  p = min(1, 2 * normcdf(-abs(z)));
  h = p < alpha;
  critical = norminv(1 - alpha / 2);
  ci = estimate + [-1 1] * critical * standardError;
  result = [h; p; ci(:); z; sampleSizes(:)];
  text = sprintf('h = %d\np = %.12g\nCI = %s\nz = %.12g\nn = %s', ...
  h, p, ti92FormatValue(ci), z, ti92FormatValue(sampleSizes));
end

function sample = ti92FiniteSample(sample, name)
  if ~isnumeric(sample) || ~isreal(sample)
    error('calculator:Ti:zSampleSRealNumericSample', '%s must be a real numeric sample.', name);
  end
  sample = sample(:);
  sample = sample(isfinite(sample));
  if isempty(sample)
    error('calculator:Ti:zSampleSContainFiniteValues', '%s must contain finite values.', name);
  end
end
%=============================================================================
