%=============================================================================
function output = ti92BasicUnaryNumber(operation, value)
  value = ti92BasicNumericValue(value, operation);
  if strcmp(operation, 'int')
    output = floor(value);
  elseif strcmp(operation, 'ipart')
    output = fix(value);
  else
    output = value - fix(value);
  end
end
%=============================================================================
