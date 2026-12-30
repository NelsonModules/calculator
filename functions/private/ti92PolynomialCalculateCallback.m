%=============================================================================
function ti92PolynomialCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluatePolynomialControls(state);
  state.controls.polynomialOutput.Value = ti92SplitLines(text);
  if ok
    state.polynomialResult = result;
    state.controls.status.Text = ti92StatusText(state, 'POLY');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
