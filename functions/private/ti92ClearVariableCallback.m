%=============================================================================
function ti92ClearVariableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = ti92SelectedVariableName(state);
  if isempty(name)
    return
  end
  [allowed, message] = ti92VariableChangeAllowed(state, name);
  if ~allowed
    state.controls.variableInfo.Value = {message};
    fig . UserData = state;
    return
  end
  try
    evalin('base', ['clear(''', name, ''')']);
    state = ti92RefreshVariableControls(state, '', ['Deleted ', name, '.']);
    state.controls.status.Text = ti92StatusText(state, 'VARS');
  catch e
    state.controls.variableInfo.Value = ti92SplitLines(e.message);
  end
  fig . UserData = state;
end
%=============================================================================
