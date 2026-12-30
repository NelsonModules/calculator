%=============================================================================
function ti92PlotSolverCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  expressions = strsplit(char(state.controls.solverExpression.Value), ';');
  state.controls.graphExpression.Value = strtrim(expressions{1});
  state.controls.xMin.Value = state.controls.solverMin.Value;
  state.controls.xMax.Value = state.controls.solverMax.Value;
  state = ti92ShowApplication(state, state.controls.graphTab, 'GRAPH');
  fig . UserData = state;
  ti92Plot2DCallback(state.controls.graphExpression, event);
end
%=============================================================================
