%=============================================================================
function ti92SolveAllCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  expression = char(state.controls.solverExpression.Value);
  parts = strsplit(expression, ';');
  [ok, text, result] = ti92FindRoots(parts{1}, state.controls.solverMin.Value, ...
  state.controls.solverMax.Value);
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ok
    state.solverResult = result;
    state.controls.status.Text = ti92StatusText(state, 'SOLVE');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
