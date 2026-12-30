%=============================================================================
function ti92ResultModeChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.resultMode = char(source.Value);
  state.controls.toolsResultMode.Value = state.resultMode;
  state.controls.modeResultMode.Value = state.resultMode;
  state.controls.status.Text = ti92StatusText(state, 'TOOLS');
  fig . UserData = state;
end
%=============================================================================
