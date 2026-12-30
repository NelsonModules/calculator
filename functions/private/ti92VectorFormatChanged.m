%=============================================================================
function ti92VectorFormatChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.vectorFormat = char(source.Value);
  state.controls.modeVectorFormat.Value = state.vectorFormat;
  state.controls.status.Text = ti92StatusText(state, 'MODE');
  fig . UserData = state;
end
%=============================================================================
