%=============================================================================
function ti92CalculusCallback(source, command)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateCalculusControls(state, command);
  state.controls.calculusOutput.Value = ti92SplitLines(text);
  if ok
    state.calculusResult = result;
    state.controls.status.Text = ti92StatusText(state, 'CALC');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
