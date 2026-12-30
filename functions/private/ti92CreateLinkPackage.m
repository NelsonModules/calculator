%=============================================================================
function [package, state] = ti92CreateLinkPackage(state, names, includeSession)
  if nargin < 3
    includeSession = false;
  end
  names = ti92LinkNameList(names);
  info = ti92WorkspaceVariableInfo();
  state = ti92SyncVariableLinks(state, info);
  variables = struct('name', {}, 'folder', {}, 'locked', {}, ...
  'archived', {}, 'value', {});
  for k = 1:numel(names)
    name = names{k};
    infoIndex = find(strcmp({info.name}, name), 1);
    entryIndex = find(strcmp({state.varLinkEntries.name}, name), 1);
    if isempty(infoIndex) || isempty(entryIndex)
      error('calculator:Ti:linkVariableVariableNotFoundS', 'Variable not found: %s.', name);
    end
    item = struct();
    item.name = name;
    item.folder = state.varLinkEntries(entryIndex).folder;
    item.locked = state.varLinkEntries(entryIndex).locked;
    item.archived = state.varLinkEntries(entryIndex).archived;
    item.value = ti92PackPersistableValue(evalin('base', name));
    variables(end + 1) = item;
  end
  package = struct('format', 'N92-LINK', 'version', 1, ...
  'kind', 'selection', 'created', now(), 'variables', variables, ...
  'folders', {state.varLinkFolders}, 'session', []);
  if includeSession
    package.kind = 'backup';
    package.session = ti92CaptureSession(state);
  end
end

function names = ti92LinkNameList(value)
  if ischar(value)
    names = {value};
  elseif isstring(value)
    names = cellstr(value);
  elseif iscell(value)
    names = value;
  else
    error('calculator:Ti:linkSelectionVariableNamesText', 'Variable names must be text.');
  end
  uniqueNames = {};
  for k = 1:numel(names)
    name = char(names{k});
    if ~isvarname(name)
      error('calculator:Ti:linkSelectionInvalidVariableNameS', 'Invalid variable name: %s.', name);
    end
    if ~any(strcmp(uniqueNames, name))
      uniqueNames{end + 1} = name;
    end
  end
  names = uniqueNames;
end
%=============================================================================
