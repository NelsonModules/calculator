%=============================================================================
function state = ti92RefreshLinkControls(state, message)
  info = ti92WorkspaceVariableInfo();
  state = ti92SyncVariableLinks(state, info);
  data = cell(numel(info), 3);
  state.linkViewNames = {info.name};
  for k = 1:numel(info)
    index = find(strcmp({state.varLinkEntries.name}, info(k).name), 1);
    entry = state.varLinkEntries(index);
    data{k, 1} = false;
    data{k, 2} = info(k).name;
    if ~strcmp(entry.folder, 'main')
      data{k, 2} = [entry.folder, '\', info(k).name];
    end
    data{k, 3} = [ti92VariableType(info(k)), ' / ', ti92LinkVariableState(entry)];
  end
  state.controls.linkTable.Data = data;
  state.controls.linkTitle.Text = ...
    ['LINK TRANSFER [', int2str(numel(info)), ' variables]'];
  if nargin > 1 && ~isempty(message)
    state.controls.linkStatus.Value = ti92SplitLines(message);
  end
end

function text = ti92LinkVariableState(entry)
  if entry.archived
    text = 'A';
  elseif entry.locked
    text = 'L';
  else
    text = '-';
  end
end
%=============================================================================
