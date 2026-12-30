%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92DataStatisticsCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseDataStatisticsCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  state = ti92EnsureStatisticsState(state);
  try
    [state, text, value] = ...
    ti92ExecuteDataStatisticsCommand(state, command, arguments);
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
