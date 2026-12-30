%=============================================================================
function value = ti92CalculusCount(value, minimum, maximum, name)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
    value ~= fix(value) || value < minimum || value > maximum
    error('calculator:Ti:calculusParameterSIntegerFromS', '%s must be an integer from %s to %s.', name, num2str(minimum), num2str(maximum));
  end
end
%=============================================================================
