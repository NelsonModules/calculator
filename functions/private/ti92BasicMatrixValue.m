%=============================================================================
function value = ti92BasicMatrixValue(value, name)
  if nargin < 2
    name = 'value';
  end
  if ~(isnumeric(value) || islogical(value)) || ndims(value) > 2
    error('calculator:Ti:matrixValueSNumericListMatrix', '%s must be a numeric list or matrix.', name);
  end
end
%=============================================================================
