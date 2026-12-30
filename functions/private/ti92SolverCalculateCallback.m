%=============================================================================
function ti92SolverCalculateCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSolverControls(state);
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ok
    state.solverResult = result;
    state.controls.status.Text = ti92StatusText(state, 'SOLVE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
