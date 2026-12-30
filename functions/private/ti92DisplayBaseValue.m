%=============================================================================
function [text, value] = ti92DisplayBaseValue(input, operation)
  if ~(isnumeric(input) || islogical(input)) || ~isscalar(input) || ...
      ~isreal(input) || ~isfinite(input) || input ~= fix(input)
    error('calculator:Ti:baseInteger', 'Base conversion requires a finite real integer scalar.');
  end
  unsigned = mod(double(input), 4294967296);
  value = unsigned;
  if value >= 2147483648
    value = value - 4294967296;
  end
  operationName = lower(char(operation));
  if strcmp(operationName, 'dec')
    text = sprintf('%.0f', value);
  elseif strcmp(operationName, 'bin')
    digits = dec2bin(unsigned);
    if value < 0
      digits = [repmat('0', 1, 32 - length(digits)), digits];
    end
    text = ['0b', digits];
  elseif strcmp(operationName, 'hex')
    digits = upper(dec2hex(unsigned));
    if value < 0
      digits = [repmat('0', 1, 8 - length(digits)), digits];
    end
    text = ['0h', digits];
  else
    error('calculator:Ti:displayOperationUnknownBaseConversion', 'Unknown base conversion.');
  end
end
%=============================================================================
