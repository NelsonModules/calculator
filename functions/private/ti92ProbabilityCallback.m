%=============================================================================
function ti92ProbabilityCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92ProbabilityCalculate(state.controls.probabilityMode.Value, ...
  state.controls.probabilityX.Value, state.controls.probabilityP1.Value, ...
  state.controls.probabilityP2.Value);
  state.controls.probabilityOutput.Text = text;
  if ok
    state.controls.status.Text = ti92StatusText(state, 'PROB');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
