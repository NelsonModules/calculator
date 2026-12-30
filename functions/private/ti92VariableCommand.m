%=============================================================================
function [handled, state, ok, text, value] = ti92VariableCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseVariableCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    [state, text, value] = ...
    ti92ExecuteVariableCommand(state, command, arguments);
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
