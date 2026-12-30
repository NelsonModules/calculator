%=============================================================================
function [handled, state, ok, text, value] = ti92TableCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseTableCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    [state, text, value] = ti92ExecuteTableCommand(state, command, arguments);
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
