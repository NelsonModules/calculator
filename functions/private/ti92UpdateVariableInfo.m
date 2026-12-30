%=============================================================================
function state = ti92UpdateVariableInfo(state)
  name = ti92SelectedVariableName(state);
  if isempty(name)
    state.controls.variableInfo.Value = {'No variables.'};
    return
  end
  info = ti92WorkspaceVariableInfo();
  info = info(strcmp({info.name}, name));
  entry = state.varLinkEntries(strcmp({state.varLinkEntries.name}, name));
  state.controls.variableName.Value = name;
  state.controls.variableFolderName.Value = entry.folder;
  status = 'RAM';
  if entry.archived
    status = 'ARCHIVED';
  end
  protection = 'editable';
  if entry.locked
    protection = 'locked';
  end
  text = sprintf('%s | %s | %s | %s | %d bytes', ti92VariableType(info), ...
  ti92VariableSizeText(info.size), status, protection, info.bytes);
  state.controls.variableInfo.Value = ti92SplitLines(text);
end
%=============================================================================
