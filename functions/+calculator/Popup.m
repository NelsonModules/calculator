%=============================================================================
function selection = Popup(items, name, titleText)
  narginchk(2, 3);
  if nargin < 3
    titleText = 'Select item';
  end
  items = ti92PopupItems(items);
  name = char(name);
  if ~isvarname(name)
    error('calculator:Ti:popupVariable', 'A valid selection variable is required.');
  end
  initial = 1;
  if evalin('base', ['exist(''', name, ''', ''var'')']) ~= 0
    candidate = evalin('base', name);
    if isnumeric(candidate) && isscalar(candidate) && isfinite(candidate) && ...
      candidate == fix(candidate) && candidate >= 1 && candidate <= numel(items)
      initial = double(candidate);
    end
  end
  if ~ti92HasVisibleApp()
    selection = initial;
    return
  end
  [chosen, accepted] = listdlg('ListString', items, ...
  'SelectionMode', 'single', 'InitialValue', initial, ...
  'Name', char(titleText), 'PromptString', char(titleText));
  if accepted && ~isempty(chosen)
    selection = chosen(1);
  else
    selection = initial;
  end
end
%=============================================================================
