%=============================================================================
function ti92NumberTheoryCallback(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text] = ti92NumberTheoryCalculate(state.controls.numberTheoryA.Value, ...
  state.controls.numberTheoryB.Value, command);
  state.controls.numberTheoryOutput.Value = ti92SplitLines(text);
  if ok
    state.controls.status.Text = ti92StatusText(state, 'NUM');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
