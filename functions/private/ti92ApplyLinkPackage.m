%=============================================================================
function [state, report] = ti92ApplyLinkPackage(state, package, policy, keepFolders)
  if nargin < 4
    keepFolders = true;
  end
  ti92ValidateLinkPackage(package);
  if ~strcmp(char(package.kind), 'selection')
    error('calculator:Ti:linkKindUseRestoreBackupBackup', 'Use Restore backup for a backup package.');
  end
  policy = lower(char(policy));
  if ~any(strcmp(policy, {'overwrite', 'skip', 'rename'}))
    error('calculator:Ti:linkPolicy', 'Unknown link conflict policy.');
  end
  state = ti92SyncVariableLinks(state, ti92WorkspaceVariableInfo());
  report = struct('imported', 0, 'skipped', 0, 'renamed', 0, ...
  'names', {{}}, 'messages', {{}});
  for k = 1:numel(package.variables)
    item = package.variables(k);
    [state, report] = ti92ApplyLinkVariable(state, item, policy, ...
      logical(keepFolders), report);
  end
  state = ti92SyncVariableLinks(state, ti92WorkspaceVariableInfo());
end

function [state, report] = ...
    ti92ApplyLinkVariable(state, item, policy, keepFolders, report)
  sourceName = char(item.name);
  targetName = sourceName;
  exists = ti92LinkVariableExists(targetName);
  if exists && strcmp(policy, 'skip')
    report = ti92SkippedLinkVariable(report, sourceName, 'already exists');
    return
  end
  if exists && strcmp(policy, 'rename')
    targetName = ti92UniqueLinkName(sourceName);
    report.renamed = report.renamed + 1;
  elseif exists
    [allowed, message] = ti92VariableWriteAllowed(state.varLinkEntries, targetName);
    if ~allowed
      report = ti92SkippedLinkVariable(report, sourceName, message);
      return
    end
  end
  value = ti92UnpackPersistableValue(item.value);
  assignin('base', targetName, value);
  folder = state.currentFolder;
  if keepFolders
    folder = char(item.folder);
  end
  state = ti92SetLinkEntry(state, targetName, folder, ...
    logical(item.locked), logical(item.archived));
  report.imported = report.imported + 1;
  report.names{end + 1} = targetName;
  if ~strcmp(targetName, sourceName)
    report.messages{end + 1} = [sourceName, ' -> ', targetName];
  end
end

function state = ti92SetLinkEntry(state, name, folder, locked, archived)
  index = find(strcmp({state.varLinkEntries.name}, name), 1);
  entry = struct('name', name, 'folder', folder, ...
  'locked', locked || archived, 'archived', archived);
  if isempty(index)
    state.varLinkEntries(end + 1) = entry;
  else
    state.varLinkEntries(index) = entry;
  end
  if ~any(strcmp(state.varLinkFolders, folder))
    state.varLinkFolders{end + 1} = folder;
  end
end

function report = ti92SkippedLinkVariable(report, name, reason)
  report.skipped = report.skipped + 1;
  report.messages{end + 1} = ['Skipped ', name, ': ', reason, '.'];
end

function result = ti92LinkVariableExists(name)
  result = evalin('base', ['exist(''', name, ''',''var'')']) ~= 0;
end

function name = ti92UniqueLinkName(baseName)
  suffix = 2;
  name = [baseName, '_2'];
  while ti92LinkVariableExists(name)
    suffix = suffix + 1;
    name = [baseName, '_', int2str(suffix)];
  end
end
%=============================================================================
