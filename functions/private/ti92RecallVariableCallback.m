%=============================================================================
function ti92RecallVariableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = ti92SelectedVariableName(state);
  if isempty(name)
    return
  end
  try
    value = evalin('base', name);
    state.controls.input.Value = name;
    state.controls.variableInfo.Value = ti92SplitLines(ti92FormatValue(value));
    state.controls.variableName.Value = name;
    state = ti92HideApplications(state);
    state.controls.status.Text = ti92StatusText(state, 'MAIN');
  catch e
    state.controls.variableInfo.Value = ti92SplitLines(e.message);
  end
  fig . UserData = state;
end
%=============================================================================
