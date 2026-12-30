%=============================================================================
function ti92CalculusCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateCalculusControls(state);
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
