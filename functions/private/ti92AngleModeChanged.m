%=============================================================================
function ti92AngleModeChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.angleMode = char(source.Value);
  if isfield(state.controls, 'toolsAngleMode')
    state.controls.toolsAngleMode.Value = state.angleMode;
  end
  if isfield(state.controls, 'modeAngleMode')
    state.controls.modeAngleMode.Value = state.angleMode;
  end
  state.controls.status.Text = ti92StatusText(state, 'TOOLS');
  fig . UserData = state;
end
%=============================================================================
