%=============================================================================
function state = ti92SyncVariableLinks(state, info)
  if ~isfield(state, 'varLinkEntries')
    state.varLinkEntries = struct('name', {}, 'folder', {}, 'locked', {}, 'archived', {});
  end
  if ~isfield(state, 'varLinkFolders') || isempty(state.varLinkFolders)
    state.varLinkFolders = {'main'};
  end
  names = {info.name};
  old = state.varLinkEntries;
  entries = struct('name', {}, 'folder', {}, 'locked', {}, 'archived', {});
  for k = 1:numel(names)
    index = [];
    if ~isempty(old)
      index = find(strcmp({old.name}, names{k}), 1);
    end
    if isempty(index)
      entry = struct('name', names{k}, 'folder', state.currentFolder, ...
      'locked', false, 'archived', false);
    else
      entry = old(index);
    end
    entries(end + 1) = entry;
    if ~any(strcmp(state.varLinkFolders, entry.folder))
      state.varLinkFolders{end + 1} = entry.folder;
    end
  end
  state.varLinkEntries = entries;
end
%=============================================================================
