%=============================================================================
function result = ti92SequenceModels(nValues, yValues, operation, parameter)
  if strcmp(operation, 'Linear recurrence fit')
    result = ti92SequenceRecurrenceFit(yValues, parameter);
  elseif strcmp(operation, 'Polynomial model')
    result = ti92SequencePolynomialFit(nValues, yValues, parameter);
  elseif strcmp(operation, 'Arithmetic model')
    result = ti92SequenceArithmeticFit(nValues, yValues);
  else
    result = ti92SequenceGeometricFit(nValues, yValues);
  end
end

function result = ti92SequenceRecurrenceFit(values, order)
  order = round(order);
  if ~isscalar(order) || order < 1 || order >= numel(values)
    error('calculator:Ti:sequenceModelRecurrenceOrderFrom1', 'Recurrence order must be from 1 to term count - 1.');
  end
  count = numel(values) - order;
  predictors = zeros(count, order);
  for k = 1:order
    predictors(:, k) = values(order - k + 1:end - k);
  end
  expected = values(order + 1:end);
  coefficients = predictors \ expected;
  residual = expected - predictors * coefficients;
  result = struct('coefficients', coefficients.', ...
  'rmse', sqrt(mean(abs(residual) .^ 2)), 'order', order);
end

function result = ti92SequencePolynomialFit(indices, values, degree)
  degree = round(degree);
  if ~isscalar(degree) || degree < 0 || degree >= numel(values)
    error('calculator:Ti:sequenceModelPolynomialDegreeOutsideAvailable', 'Polynomial degree is outside the available range.');
  end
  coefficients = polyfit(indices, values, degree);
  residual = values - polyval(coefficients, indices);
  result = struct('coefficients', coefficients, ...
  'rmse', sqrt(mean(abs(residual) .^ 2)), 'degree', degree);
end

function result = ti92SequenceArithmeticFit(indices, values)
  coefficients = polyfit(indices, values, 1);
  residual = values - polyval(coefficients, indices);
  result = struct('difference', coefficients(1), 'intercept', coefficients(2), ...
  'rmse', sqrt(mean(abs(residual) .^ 2)));
end

function result = ti92SequenceGeometricFit(indices, values)
  previous = values(1:end - 1);
  following = values(2:end);
  denominator = previous' * previous;
  if denominator == 0
    error('calculator:Ti:sequenceModelNonzeroSequenceRequired', 'A nonzero sequence is required.');
  end
  ratio = (previous' * following) / denominator;
  predicted = values(1) * ratio .^ (indices - indices(1));
  residual = values - predicted;
  result = struct('firstIndex', indices(1), 'firstValue', values(1), ...
  'ratio', ratio, 'rmse', sqrt(mean(abs(residual) .^ 2)));
end
%=============================================================================
