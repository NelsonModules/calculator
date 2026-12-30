%=============================================================================
function [value, numeric, text] = ti92AngleArgument(input)
  if ischar(input) || (isstring(input) && isscalar(input))
    text = char(input);
  else
    text = mat2str(input, 17);
  end
  if isnumeric(input) || islogical(input)
    value = input;
    numeric = true;
    return
  end
  try
    source = strrep(char(input), '{', '[');
    source = strrep(source, '}', ']');
    value = evalin('base', source);
    numeric = isnumeric(value) || islogical(value);
    if ~numeric && (ischar(value) || (isstring(value) && isscalar(value)))
      text = char(value);
    end
  catch
    value = [];
    numeric = false;
  end
end
%=============================================================================
