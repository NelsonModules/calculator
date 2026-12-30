%=============================================================================
function index = ti92SelectToolbarChoice(items, queued)
  index = 1;
  if isnumeric(queued) && isscalar(queued) && isfinite(queued) && ...
    queued == fix(queued) && queued >= 1 && queued <= numel(items)
    index = double(queued);
    return
  end
  if ~ti92HasVisibleApp()
    return
  end
  [chosen, accepted] = listdlg('ListString', items, 'SelectionMode', 'single', ...
  'InitialValue', 1, 'Name', 'Program Toolbar', ...
  'PromptString', 'Select a command');
  if accepted && ~isempty(chosen)
    index = chosen(1);
  end
end
%=============================================================================
