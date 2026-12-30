%=============================================================================
function [result, text] = ti92MeanTInterval(x, alpha)
  if ~isnumeric(x) || ~isreal(x)
    error('calculator:Ti:intervalSampleXRealNumericSample', 'X must be a real numeric sample.');
  end
  x = x(:);
  x = x(isfinite(x));
  if numel(x) < 2
    error('calculator:Ti:intervalSampleMeanTIntervalRequires', 'A mean t interval requires at least two finite values.');
  end
  estimate = mean(x);
  degreesFreedom = numel(x) - 1;
  standardError = std(x) / sqrt(numel(x));
  critical = tinv(1 - alpha / 2, degreesFreedom);
  ci = estimate + [-1 1] * critical * standardError;
  result = [ci(:); estimate; standardError; degreesFreedom];
  text = sprintf('CI = %s\nmean = %.12g\nSE = %.12g\ndf = %d', ...
  ti92FormatValue(ci), estimate, standardError, degreesFreedom);
end
%=============================================================================
