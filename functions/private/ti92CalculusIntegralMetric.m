%=============================================================================
function result = ti92CalculusIntegralMetric(fn, lower, upper, operation)
  lengthValue = upper - lower;
  if strcmp(operation, 'mean')
    result = integral(fn, lower, upper) / lengthValue;
  elseif strcmp(operation, 'rms')
    result = sqrt(integral(@(value) abs(fn(value)).^2, lower, upper) / lengthValue);
  elseif strcmp(operation, 'absarea')
    result = integral(@(value) abs(fn(value)), lower, upper);
  elseif strcmp(operation, 'volume')
    result = pi * integral(@(value) abs(fn(value)).^2, lower, upper);
  else
    derivative = @(value) ti92NumericDerivative(fn, value, 1);
    result = 2 * pi * integral(@(value) ...
    abs(fn(value)) .* sqrt(1 + derivative(value).^2), lower, upper);
  end
end
%=============================================================================
