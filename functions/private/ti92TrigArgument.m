%=============================================================================
function [value, numeric, source] = ti92TrigArgument(input, angleMode)
  if ischar(input) || (isstring(input) && isscalar(input))
    source = char(input);
  else
    source = mat2str(input, 17);
  end
  if isnumeric(input) || islogical(input)
    value = input;
    numeric = true;
    return
  end
  try
    normalized = ti92BasicExpression(source, angleMode);
    value = evalin('base', normalized);
    numeric = isnumeric(value) || islogical(value);
    if ~numeric && (ischar(value) || (isstring(value) && isscalar(value)))
      source = char(value);
    end
  catch
    value = [];
    numeric = false;
  end
end
%=============================================================================
