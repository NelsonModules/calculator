%=============================================================================
function ti92ConicCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateConicControls(state);
  state.controls.conicOutput.Value = ti92SplitLines(text);
  if ok
    state.conicResult = result;
    state.controls.status.Text = ti92StatusText(state, 'CONIC');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
