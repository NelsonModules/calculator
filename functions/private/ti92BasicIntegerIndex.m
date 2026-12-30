%=============================================================================
function value = ti92BasicIntegerIndex(value, name, minimum)
  if nargin < 3
    minimum = 1;
  end
  if ~isnumeric(value) || ~isscalar(value) || ~isfinite(value) || ...
      value ~= fix(value) || value < minimum
    error('calculator:Ti:matrixIndexSIntegerAtLeast', '%s must be an integer of at least %s.', name, num2str(minimum));
  end
  value = double(value);
end
%=============================================================================
