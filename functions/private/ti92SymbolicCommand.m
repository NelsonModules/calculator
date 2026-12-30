%=============================================================================
function ti92SymbolicCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92SymbolicEvaluate(state.controls.symbolicExpression.Value, ...
  command, state.controls.symbolicVariable.Value, state.controls.symbolicPoint.Value);
  state.controls.symbolicOutput.Value = ti92SplitLines(text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'CAS');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
