%=============================================================================
function ti92RefreshVariablesCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state = ti92RefreshVariableControls(state, '', 'Workspace refreshed.');
  state.controls.status.Text = ti92StatusText(state, 'VARS');
  fig . UserData = state;
end
%=============================================================================
