%=============================================================================
function state = ti92RefreshVariableControls(state, selectedName, message)
  info = ti92WorkspaceVariableInfo();
  state = ti92SyncVariableLinks(state, info);
  folders = [{'All folders'}, state.varLinkFolders];
  currentFolder = char(state.controls.variableFolderFilter.Value);
  state.controls.variableFolderFilter.Items = folders;
  if ~any(strcmp(folders, currentFolder))
    currentFolder = 'All folders';
  end
  state.controls.variableFolderFilter.Value = currentFolder;
  state.controls.variableTitle.Text = ['VAR-LINK [', state.currentFolder, ']'];
  [items, names] = ti92VariableDisplayItems(state, info);
  state.variableViewNames = names;
  state.controls.variableList.Items = items;
  index = find(strcmp(names, selectedName), 1);
  if isempty(index)
    index = 1;
  end
  state.controls.variableList.Value = items{index};
  if ~isempty(names)
    state.controls.variableName.Value = names{index};
    entry = state.varLinkEntries(strcmp({state.varLinkEntries.name}, names{index}));
    state.controls.variableFolderName.Value = entry.folder;
  else
    state.controls.variableName.Value = '';
  end
  if isempty(message)
    state = ti92UpdateVariableInfo(state);
  else
    state.controls.variableInfo.Value = ti92SplitLines(message);
  end
end
%=============================================================================
