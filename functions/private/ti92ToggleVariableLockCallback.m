%=============================================================================
function ti92ToggleVariableLockCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = ti92SelectedVariableName(state);
  index = find(strcmp({state.varLinkEntries.name}, name), 1);
  if isempty(index)
    return
  end
  if state.varLinkEntries(index).archived
    state = ti92RefreshVariableControls(state, name, ...
    'Archived variables remain locked until unarchived.');
    fig.UserData = state;
    return
  end
  state.varLinkEntries(index).locked = ~state.varLinkEntries(index).locked;
  state = ti92RefreshVariableControls(state, name, 'Variable protection updated.');
  fig . UserData = state;
end
%=============================================================================
