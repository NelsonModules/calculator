%=============================================================================
function ti92DisplayDigitsChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.displayDigits = max(0, min(12, round(source.Value)));
  source.Value = state.displayDigits;
  state.controls.toolsDisplayDigits.Value = state.displayDigits;
  state.controls.modeDisplayDigits.Value = state.displayDigits;
  state.controls.status.Text = ti92StatusText(state, 'TOOLS');
  fig . UserData = state;
end
%=============================================================================
