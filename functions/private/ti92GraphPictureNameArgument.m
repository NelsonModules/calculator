%=============================================================================
function name = ti92GraphPictureNameArgument(value)
  name = strtrim(char(value));
  if startsWith(name, '#')
    expression = ti92IndirectionNameExpression(name);
    name = calculator.Indirect('name', evalin('base', expression));
    return
  end
  if length(name) >= 2 && ...
      ((name(1) == '"' && name(end) == '"') || ...
      (name(1) == '''' && name(end) == ''''))
    name = name(2:end - 1);
  end
end
%=============================================================================
