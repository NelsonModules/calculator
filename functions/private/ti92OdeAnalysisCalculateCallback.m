%=============================================================================
function ti92OdeAnalysisCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateOdeAnalysisControls(state);
  state.controls.odeAnalysisOutput.Value = ti92SplitLines(text);
  if ok
    state.odeAnalysisResult = result;
    state.controls.status.Text = ti92StatusText(state, 'ODE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
