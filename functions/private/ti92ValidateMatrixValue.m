%=============================================================================
function ti92ValidateMatrixValue(value, name)
  if ~isnumeric(value) || isempty(value) || ndims(value) > 2 || ...
    any(~isfinite(value(:)))
    error('calculator:Ti:matrixValueSNonemptyFiniteNumeric', '%s must be a nonempty finite numeric matrix.', name);
  end
end
%=============================================================================
