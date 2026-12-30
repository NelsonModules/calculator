%=============================================================================
function ti92MemoryVariablesCallback(source, event)
  fig = ancestor(source, 'figure');
  state = ti92RefreshVariableControls(fig.UserData, '', 'Workspace refreshed.');
  state = ti92ShowApplication(state, state.controls.variablesTab, 'VARS');
  fig.UserData = state;
end
%=============================================================================
