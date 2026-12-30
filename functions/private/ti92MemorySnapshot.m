%=============================================================================
function [state, snapshot] = ti92MemorySnapshot(state)
  info = ti92WorkspaceVariableInfo();
  state = ti92SyncVariableLinks(state, info);
  types = {'Numeric', 'List', 'Matrix', 'Text', 'Function', ...
    'Graph DB', 'Graph Pic', 'Structure', 'Other'};
  typeBytes = zeros(numel(types), 1);
  typeCounts = zeros(numel(types), 1);
  archiveBytes = 0;
  ramVariableBytes = 0;
  locations = cell(numel(info), 1);
  for k = 1:numel(info)
    type = ti92VariableType(info(k));
    index = find(strcmp(types, type), 1);
    if isempty(index)
      index = numel(types);
    end
    bytes = double(info(k).bytes);
    typeBytes(index) = typeBytes(index) + bytes;
    typeCounts(index) = typeCounts(index) + 1;
    entry = state.varLinkEntries(strcmp({state.varLinkEntries.name}, info(k).name));
    if entry.archived
      archiveBytes = archiveBytes + bytes;
      locations{k} = 'Archive';
    else
      ramVariableBytes = ramVariableBytes + bytes;
      locations{k} = 'RAM';
    end
  end
  historyBytes = ti92HistoryByteCount(state.history);
  ramCapacity = 188 * 1024;
  archiveCapacity = 384 * 1024;
  snapshot = struct('Info', info, 'Locations', {locations}, ...
    'Types', {types}, 'TypeBytes', typeBytes, 'TypeCounts', typeCounts, ...
    'HistoryBytes', historyBytes, ...
    'RamUsed', ramVariableBytes + historyBytes, ...
    'RamCapacity', ramCapacity, 'ArchiveUsed', archiveBytes, ...
    'ArchiveCapacity', archiveCapacity, 'VariableCount', numel(info));
  snapshot.RamFree = max(0, snapshot.RamCapacity - snapshot.RamUsed);
  snapshot.ArchiveFree = max(0, snapshot.ArchiveCapacity - snapshot.ArchiveUsed);
end

function bytes = ti92HistoryByteCount(history)
  bytes = 0;
  for k = 1:numel(history)
    bytes = bytes + 2 * (length(char(history{k})) + 1);
  end
end
%=============================================================================
