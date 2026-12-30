%=============================================================================
function ti92RequireVariableArgumentCount(arguments, minimum, maximum, command)
  count = numel(arguments);
  if count < minimum || count > maximum
    expected = num2str(minimum);
    if minimum ~= maximum
      expected = [expected, ' to ', num2str(maximum)];
    end
    error('calculator:Ti:variableArguments', '%s expects %s argument(s).', command, expected);
  end
end
%=============================================================================
