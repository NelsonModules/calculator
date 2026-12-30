%=============================================================================
function ti92ToggleVariableArchiveCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = ti92SelectedVariableName(state);
  index = find(strcmp({state.varLinkEntries.name}, name), 1);
  if isempty(index)
    return
  end
  archived = ~state.varLinkEntries(index).archived;
  state.varLinkEntries(index).archived = archived;
  state.varLinkEntries(index).locked = archived;
  state = ti92RefreshVariableControls(state, name, 'Archive status updated.');
  fig . UserData = state;
end
%=============================================================================
