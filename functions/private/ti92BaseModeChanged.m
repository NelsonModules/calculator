%=============================================================================
function ti92BaseModeChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.baseMode = ti92BaseModeName(source.Value);
  state.controls.modeBaseMode.Value = state.baseMode;
  state.controls.status.Text = ti92StatusText(state, 'MODE');
  fig . UserData = state;
end
%=============================================================================
