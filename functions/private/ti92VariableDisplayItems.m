%=============================================================================
function [items, names] = ti92VariableDisplayItems(state, info)
  items = {};
  names = {};
  folderFilter = char(state.controls.variableFolderFilter.Value);
  typeFilter = char(state.controls.variableTypeFilter.Value);
  for k = 1:numel(info)
    entryIndex = find(strcmp({state.varLinkEntries.name}, info(k).name), 1);
    entry = state.varLinkEntries(entryIndex);
    type = ti92VariableType(info(k));
    if ~strcmp(folderFilter, 'All folders') && ~strcmp(folderFilter, entry.folder)
      continue
    end
    if ~strcmp(typeFilter, 'All types') && ~strcmp(typeFilter, type)
      continue
    end
    flags = '--';
    if entry.locked
      flags(1) = 'L';
    end
    if entry.archived
      flags(2) = 'A';
    end
    items{end + 1} = sprintf('%s %s\\%s  %s  %s', flags, entry.folder, ...
    info(k).name, type, ti92VariableSizeText(info(k).size));
    names{end + 1} = info(k).name;
  end
  if isempty(items)
    items = {'(no matching variables)'};
  end
end
%=============================================================================
