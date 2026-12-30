%=============================================================================
function ti92MemoryCleanupCallback(source, event)
  fig = ancestor(source, 'figure');
  [state, clearedCount] = ti92NewProblem(fig.UserData);
  state = ti92RefreshMemoryControls(state);
  state.controls.status.Text = ...
    ti92StatusText(state, [num2str(clearedCount), ' CLEARED']);
  fig.UserData = state;
end
%=============================================================================
