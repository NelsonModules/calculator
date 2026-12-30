%=============================================================================
function state = ti92RefreshMemoryControls(state)
  [state, snapshot] = ti92MemorySnapshot(state);
  state.memorySnapshot = snapshot;
  totalUsed = snapshot.RamUsed + snapshot.ArchiveUsed;
  totalCapacity = snapshot.RamCapacity + snapshot.ArchiveCapacity;
  summary = {'RAM', ti92FormatByteCount(snapshot.RamUsed), ...
      ti92FormatByteCount(snapshot.RamFree), ti92FormatByteCount(snapshot.RamCapacity); ...
    'Archive', ti92FormatByteCount(snapshot.ArchiveUsed), ...
      ti92FormatByteCount(snapshot.ArchiveFree), ti92FormatByteCount(snapshot.ArchiveCapacity); ...
    'Total', ti92FormatByteCount(totalUsed), ...
      ti92FormatByteCount(max(0, totalCapacity - totalUsed)), ...
      ti92FormatByteCount(totalCapacity)};
  state.controls.memorySummary.Data = summary;
  categories = cell(numel(snapshot.Types) + 1, 3);
  for k = 1:numel(snapshot.Types)
    categories(k, :) = {snapshot.Types{k}, snapshot.TypeCounts(k), ...
      ti92FormatByteCount(snapshot.TypeBytes(k))};
  end
  categories(end, :) = {'History', numel(state.history), ...
    ti92FormatByteCount(snapshot.HistoryBytes)};
  state.controls.memoryCategories.Data = categories;
  state.controls.memoryVariables.Data = ti92LargestVariables(snapshot, 4);
  state.controls.memoryTitle.Text = ...
    ['MEMORY  ', num2str(snapshot.VariableCount), ' variable(s)'];
end

function data = ti92LargestVariables(snapshot, maximum)
  info = snapshot.Info;
  data = cell(0, 3);
  if isempty(info)
    return
  end
  bytes = double([info.bytes]);
  [unused, order] = sort(bytes);
  order = order(end:-1:1);
  count = min(maximum, numel(order));
  data = cell(count, 3);
  for k = 1:count
    index = order(k);
    data(k, :) = {char(info(index).name), snapshot.Locations{index}, ...
      ti92FormatByteCount(info(index).bytes)};
  end
end
%=============================================================================
