%=============================================================================
function ti92NumberFormatChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.numberFormat = char(source.Value);
  state.controls.toolsNumberFormat.Value = state.numberFormat;
  state.controls.modeNumberFormat.Value = state.numberFormat;
  state.controls.status.Text = ti92StatusText(state, 'TOOLS');
  fig . UserData = state;
end
%=============================================================================
