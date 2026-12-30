%=============================================================================
function output = Log(operation, value)
  narginchk(2, 2);
  if ~(isnumeric(value) || islogical(value))
    error('calculator:Ti:logType', 'A logarithm requires a numeric value.');
  end
  operation = lower(char(operation));
  if ~any(strcmp(operation, {'ln', 'log'}))
    error('calculator:Ti:logOperation', 'Unknown logarithm operation.');
  end
  value = double(value);
  if ismatrix(value) && ~isvector(value) && size(value, 1) == size(value, 2)
    output = logm(value);
  else
    output = log(value);
  end
  if strcmp(operation, 'log')
    output = output / log(10);
  end
end
%=============================================================================
