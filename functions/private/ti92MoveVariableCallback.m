%=============================================================================
function ti92MoveVariableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = ti92SelectedVariableName(state);
  folder = strtrim(char(state.controls.variableFolderName.Value));
  [allowed, message] = ti92VariableChangeAllowed(state, name);
  if ~allowed
    state.controls.variableInfo.Value = {message};
  elseif ~isvarname(folder) || length(folder) > 8
    state.controls.variableInfo.Value = {'Folder names require 1-8 identifier characters.'};
  else
    index = find(strcmp({state.varLinkEntries.name}, name), 1);
    state.varLinkEntries(index).folder = folder;
    if ~any(strcmp(state.varLinkFolders, folder))
      state.varLinkFolders{end + 1} = folder;
    end
    state.controls.variableFolderFilter.Value = 'All folders';
    state = ti92RefreshVariableControls(state, name, ['Moved to ', folder, '.']);
  end
  fig . UserData = state;
end
%=============================================================================
