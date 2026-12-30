%=============================================================================
function ti92CopyVariableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  oldName = ti92SelectedVariableName(state);
  newName = strtrim(char(state.controls.variableName.Value));
  if isempty(oldName)
    return
  elseif ~isvarname(newName)
    state.controls.variableInfo.Value = {'Invalid variable name.'};
  elseif evalin('base', ['exist(''', newName, ''', ''var'')']) ~= 0
    state.controls.variableInfo.Value = {['Variable already exists: ', newName, '.']};
  else
    assignin('base', newName, evalin('base', oldName));
    state = ti92RefreshVariableControls(state, newName, ['Copied ', oldName, '.']);
  end
  fig . UserData = state;
end
%=============================================================================
