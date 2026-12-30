%=============================================================================
function ti92InsertConstantCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    [value, unit] = ti92ConstantValue(state.controls.constantName.Value);
    state.controls.input.Value = [state.controls.input.Value, num2str(value, 16)];
    state.controls.unitOutput.Value = {char(state.controls.constantName.Value); ...
    [num2str(value, 16), ' ', unit]};
    state.controls.status.Text = ti92StatusText(state, 'MAIN');
    state = ti92HideApplications(state);
  catch e
    state.controls.unitOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
