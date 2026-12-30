%=============================================================================
function value = ti92BasicNumericValue(value, name)
  if ~(isnumeric(value) || islogical(value))
    error('calculator:Ti:numberValueSRequiresNumericValues', '%s requires numeric values.', name);
  end
end
%=============================================================================
