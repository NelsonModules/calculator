%=============================================================================
function ti92ComplexFormatChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.complexFormat = char(source.Value);
  state.controls.toolsComplexFormat.Value = state.complexFormat;
  state.controls.modeComplexFormat.Value = state.complexFormat;
  state.controls.status.Text = ti92StatusText(state, 'MODE');
  fig . UserData = state;
end
%=============================================================================
