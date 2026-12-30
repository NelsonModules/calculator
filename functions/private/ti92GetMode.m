%=============================================================================
function value = ti92GetMode(state, mode)
  key = ti92ModeKey(mode);
  if strcmp(key, 'all')
    value = ti92AllModeSettings(state);
    return
  end
  value = ti92ModeValue(state, key);
end

function settings = ti92AllModeSettings(state)
  names = {'Graph', 'Display Digits', 'Angle', 'Exponential Format', ...
    'Complex Format', 'Vector Format', 'Pretty Print', 'Split Screen', ...
    'Split 1 App', 'Split 2 App', 'Number of Graphs', 'Graph 2', ...
    'Split Screen Ratio', 'Exact/Approx', 'Base'};
  settings = cell(numel(names), 2);
  for k = 1:numel(names)
    settings{k, 1} = names{k};
    settings{k, 2} = ti92ModeValue(state, ti92ModeKey(names{k}));
  end
end
%=============================================================================
