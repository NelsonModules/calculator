%=============================================================================
function ti92ConvertUnitsCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92ConvertUnits(state.controls.unitValue.Value, ...
  state.controls.unitFrom.Value, state.controls.unitTo.Value);
  state.controls.unitOutput.Value = ti92SplitLines(text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'UNIT');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
