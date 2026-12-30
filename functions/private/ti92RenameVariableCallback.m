%=============================================================================
function ti92RenameVariableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  oldName = ti92SelectedVariableName(state);
  newName = strtrim(char(state.controls.variableName.Value));
  [allowed, message] = ti92VariableChangeAllowed(state, oldName);
  if ~allowed
    state.controls.variableInfo.Value = {message};
  elseif ~isvarname(newName)
    state.controls.variableInfo.Value = {'Invalid variable name.'};
  elseif evalin('base', ['exist(''', newName, ''', ''var'')']) ~= 0
    state.controls.variableInfo.Value = {['Variable already exists: ', newName, '.']};
  else
    value = evalin('base', oldName);
    assignin('base', newName, value);
    evalin('base', ['clear(''', oldName, ''')']);
    index = find(strcmp({state.varLinkEntries.name}, oldName), 1);
    state.varLinkEntries(index).name = newName;
    state = ti92RefreshVariableControls(state, newName, ['Renamed ', oldName, '.']);
  end
  fig . UserData = state;
end
%=============================================================================
