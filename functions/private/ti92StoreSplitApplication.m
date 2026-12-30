%=============================================================================
function state = ti92StoreSplitApplication(state, key, requested)
  requestedKey = ti92ModeKey(requested);
  aliases = {'yeditor', 'windoweditor', 'graph', 'datamatrixeditor', ...
    'numericsolver', 'texteditor'};
  values = {'Y= / Graph', 'Y= / Graph', 'Y= / Graph', 'Data/Matrix', ...
    'Solver', 'Text Editor'};
  index = find(strcmp(aliases, requestedKey), 1);
  if isempty(index)
    names = ti92ApplicationNames();
    normalized = cellfun(@ti92ModeKey, names, 'UniformOutput', false);
    index = find(strcmp(normalized, requestedKey), 1);
    if isempty(index)
      error('calculator:Ti:setModeUnsupportedSplitScreenApplication', 'Unsupported split-screen application.');
    end
    value = names{index};
  else
    value = values{index};
  end
  pane = 1;
  if strcmp(key, 'split2app')
    pane = 2;
  end
  state.(['splitApp', num2str(pane)]) = value;
  state.controls.(['modeSplitApp', num2str(pane)]).Value = value;
end
%=============================================================================
