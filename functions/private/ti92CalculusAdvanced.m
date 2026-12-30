%=============================================================================
function result = ti92CalculusAdvanced(fn, point, lower, upper, operation, parameter)
  if any(strcmp(operation, {'roots', 'stationary', 'inflection'}))
    ti92RequireCalculusRange(lower, upper);
    target = ti92CalculusTargetFunction(fn, operation);
    result = ti92CalculusRoots(target, lower, upper, parameter);
  elseif any(strcmp(operation, {'mean', 'rms', 'absarea', 'volume', 'surface'}))
    ti92RequireCalculusRange(lower, upper);
    result = ti92CalculusIntegralMetric(fn, lower, upper, operation);
  elseif strcmp(operation, 'taylorcoeff')
    result = ti92CalculusTaylor(fn, point, parameter);
  elseif strcmp(operation, 'taylorvalue')
    if numel(parameter) ~= 2
      error('calculator:Ti:calculusTaylor', 'Taylor value requires [order target].');
    end
    coefficients = ti92CalculusTaylor(fn, point, parameter(1));
    powers = 0:numel(coefficients) - 1;
    result = sum(coefficients .* (parameter(2) - point).^powers);
  elseif strcmp(operation, 'secant')
    ti92RequireCalculusRange(lower, upper);
    result = (fn(upper) - fn(lower)) / (upper - lower);
  elseif strcmp(operation, 'tangent')
    slope = ti92NumericDerivative(fn, point, 1);
    result = [slope fn(point) - slope * point];
  elseif strcmp(operation, 'newton')
    result = ti92CalculusNewton(fn, point, parameter);
  elseif any(strcmp(operation, {'functiontable', 'derivativetable', 'cumulative'}))
    ti92RequireCalculusRange(lower, upper);
    result = ti92CalculusTable(fn, lower, upper, operation, parameter);
  elseif strcmp(operation, 'fourier')
    ti92RequireCalculusRange(lower, upper);
    result = ti92CalculusFourier(fn, lower, upper, parameter);
  else
    error('calculator:Ti:calculusCommand', 'Unknown calculus command: %s', operation);
  end
end

function target = ti92CalculusTargetFunction(fn, operation)
  if strcmp(operation, 'roots')
    target = fn;
  elseif strcmp(operation, 'stationary')
    target = @(value) ti92NumericDerivative(fn, value, 1);
  else
    target = @(value) ti92NumericDerivative(fn, value, 2);
  end
end
%=============================================================================
