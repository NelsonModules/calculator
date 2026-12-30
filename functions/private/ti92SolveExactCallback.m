%=============================================================================
function ti92SolveExactCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92SolveSystemExact(state.controls.solverExpression.Value, ...
  state.controls.solverVariables.Value);
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ok
    state.solverResult = text;
    state.controls.status.Text = ti92StatusText(state, 'SOLVE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
