%=============================================================================
function [handled, state, ok, text, value] = ...
    ti92GraphDrawingCommand(state, expression)
  handled = false;
  ok = false;
  text = '';
  value = [];
  [command, arguments] = ti92ParseGraphDrawingCommand(expression);
  if isempty(command)
    return
  end
  handled = true;
  try
    [state, text, value, refresh] = ...
    ti92ExecuteGraphDrawingCommand(state, command, arguments);
    state.controls.graphDrawList.Items = ...
    ti92GraphDrawingObjectItems(state.graphDrawObjects);
    state.controls.graphDrawList.Value = state.controls.graphDrawList.Items{1};
    state.controls.graphDrawStatus.Text = text;
    state.graphCommandRefresh = refresh;
    state.graphCommandTarget = 'graph';
    state.graphCommandAfterPlot = '';
    ok = true;
  catch e
    text = e.message;
  end
end
%=============================================================================
