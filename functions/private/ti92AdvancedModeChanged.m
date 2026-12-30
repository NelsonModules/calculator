%=============================================================================
function ti92AdvancedModeChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  mode = char(source.Value);
  state = ti92ApplyAdvancedGraphMode(state, mode, true);
  state.controls.status.Text = ti92StatusText(state, 'GRAPH');
  fig . UserData = state;
end
%=============================================================================
