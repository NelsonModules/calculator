%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92GraphControlCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseGraphControlCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    state.graphCommandTarget = 'graph';
    [state, text, refresh, afterPlot] = ...
    ti92ExecuteGraphControlCommand(state, command, arguments);
    state.graphCommandRefresh = refresh;
    state.graphCommandAfterPlot = afterPlot;
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
