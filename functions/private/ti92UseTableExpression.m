%=============================================================================
function ti92UseTableExpression(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.controls.graphExpression.Value = state.controls.tableExpression.Value;
  state = ti92ShowApplication(state, state.controls.graphTab, 'GRAPH');
  fig . UserData = state;
end
%=============================================================================
