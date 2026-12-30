%=============================================================================
function value = ti92SolverCount(value, minimum, maximum, name)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
    value ~= fix(value) || value < minimum || value > maximum
    error('calculator:Ti:solverParameterSIntegerFromS', '%s must be an integer from %s to %s.', name, num2str(minimum), num2str(maximum));
  end
end
%=============================================================================
