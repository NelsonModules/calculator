%=============================================================================
function value = ti92ConvertProgramInput(defaultValue, text, asString)
  if asString
    value = char(text);
  elseif ~isempty(defaultValue)
    value = defaultValue;
  elseif isempty(strtrim(text))
    value = [];
  else
    value = evalin('base', char(text));
  end
end
%=============================================================================
