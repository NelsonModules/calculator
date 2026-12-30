%=============================================================================
function result = ti92CalculusValue(value, expression, variable)
  eval([variable, ' = value;']);
  result = eval(expression);
  if ~isnumeric(result) || any(~isfinite(result(:)))
    error('calculator:Ti:calculusValue', 'Expression must return finite numeric values.');
  end
end
%=============================================================================
