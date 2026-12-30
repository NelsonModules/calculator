%=============================================================================
function [text, result] = ti92CalculateRegression(x, y, command, options)
  command = ti92RegressionCommandId(command);
  if nargin < 4
    options = struct();
  end
  minimum = ti92RegressionMinimumCount(command);
  if numel(x) ~= numel(y) || numel(x) < minimum
    error('calculator:Ti:dataSizeXYHaveSame', 'X and Y must have the same length of at least %s.', num2str(minimum));
  end
  if ~isreal(x) || ~isreal(y) || any(~isfinite(x)) || any(~isfinite(y))
    error('calculator:Ti:statisticsDataRegressionDataContainFinite', 'Regression data must contain finite real values.');
  end
  if strcmp(command, 'linear')
    coefficients = polyfit(x, y, 1);
  elseif strcmp(command, 'quadratic')
    coefficients = polyfit(x, y, 2);
  elseif strcmp(command, 'cubic')
    coefficients = polyfit(x, y, 3);
  elseif strcmp(command, 'quartic')
    coefficients = polyfit(x, y, 4);
  elseif strcmp(command, 'medianmedian')
    coefficients = ti92MedianMedianFit(x, y);
  elseif strcmp(command, 'sinusoidal')
    coefficients = ti92FitSinusoidalRegression(x, y, options);
  elseif strcmp(command, 'logistic')
    coefficients = ti92FitLogisticRegression(x, y, options);
  elseif strcmp(command, 'logarithmic')
    if any(x <= 0)
      error('calculator:Ti:logData', 'Logarithmic regression requires positive X values.');
    end
    linear = polyfit(log(x), y, 1);
    coefficients = [linear(2); linear(1)];
  elseif strcmp(command, 'power')
    if any(x <= 0) || any(y <= 0)
      error('calculator:Ti:powerData', 'Power regression requires positive X and Y values.');
    end
    linear = polyfit(log(x), log(y), 1);
    coefficients = [exp(linear(2)); linear(1)];
  else
    if any(y <= 0)
      error('calculator:Ti:expData', 'Exponential regression requires positive Y values.');
    end
    linear = polyfit(x, log(y), 1);
    coefficients = [exp(linear(2)); exp(linear(1))];
  end
  fitted = ti92RegressionEvaluate(command, coefficients, x);
  rSquared = ti92RSquared(y, fitted);
  result = [coefficients(:); rSquared];
  text = ti92RegressionText(command, coefficients, rSquared);
end

function count = ti92RegressionMinimumCount(command)
  if strcmp(command, 'quartic')
    count = 5;
  elseif any(strcmp(command, {'cubic', 'sinusoidal', 'logistic'}))
    count = 4;
  elseif any(strcmp(command, {'quadratic', 'medianmedian'}))
    count = 3;
  else
    count = 2;
  end
end
%=============================================================================
