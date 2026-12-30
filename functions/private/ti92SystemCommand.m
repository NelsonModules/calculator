%=============================================================================
function [handled, state, ok, text, value] = ti92SystemCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseSystemCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    [state, text, value] = ti92ExecuteSystemCommand(state, command, arguments);
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
