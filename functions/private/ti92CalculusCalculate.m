%=============================================================================
function [ok, text, result] = ...
  ti92CalculusCalculate(expression, variable, point, lower, upper, operation, parameter)
  result = [];
  try
    expression = char(expression);
    variable = char(variable);
    operation = ti92CalculusOperationId(operation);
    if nargin < 7
      parameter = 6;
    end
    if ~isvarname(variable)
      error('calculator:Ti:calculusVariable', 'Variable must be a valid name.');
    end
    if any(~isfinite([point lower upper]))
      error('calculator:Ti:calculusInput', 'Point and range values must be finite.');
    end
    fn = @(value) ti92CalculusValue(value, expression, variable);
    result = ti92CalculusCore(fn, point, lower, upper, operation, parameter);
    text = [operation, ':', sprintf('\n'), ti92FormatValue(result)];
    ok = true;
  catch e
    text = e.message;
    ok = false;
  end
end
%=============================================================================
