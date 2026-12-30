%=============================================================================
function names = ti92VariableNames(arguments, minimum, maximum, command)
  ti92RequireVariableArgumentCount(arguments, minimum, maximum, command);
  names = cell(1, numel(arguments));
  for k = 1:numel(arguments)
    name = ti92GraphDrawingTextArgument(arguments{k});
    if startsWith(name, '#')
      expression = ti92IndirectionNameExpression(name);
      name = calculator.Indirect('name', evalin('base', expression));
    end
    if ~isvarname(name)
      error('calculator:Ti:variableNameInvalidVariableNameS', 'Invalid variable name: %s.', name);
    end
    names{k} = name;
  end
end
%=============================================================================
