%=============================================================================
function output = Power(operation, value)
  narginchk(2, 2);
  if ~(isnumeric(value) || islogical(value))
    error('calculator:Ti:powerType', 'An exponential requires a numeric value.');
  end
  operation = lower(char(operation));
  if ~any(strcmp(operation, {'e', 'ten'}))
    error('calculator:Ti:powerOperation', 'Unknown exponential operation.');
  end
  value = double(value);
  matrixInput = ismatrix(value) && ~isvector(value) && ...
    size(value, 1) == size(value, 2);
  if matrixInput && strcmp(operation, 'e')
    output = expm(value);
  elseif matrixInput
    output = expm(log(10) * value);
  elseif strcmp(operation, 'e')
    output = exp(value);
  else
    output = 10 .^ value;
  end
end
%=============================================================================
