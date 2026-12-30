%=============================================================================
function value = ti92IoCoordinate(value, maximum, name)
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
    value ~= fix(value) || value < 1 || value > maximum
    error('calculator:Ti:ioCoordinate', 'Program I/O %s must be an integer from 1 to %s.', name, num2str(maximum));
  end
  value = double(value);
end
%=============================================================================
