%=============================================================================
function definitions = ti92ParseCustomMenuData(data)
  if ~iscell(data) || ~isequal(size(data), [8 3])
    error('calculator:Ti:customMenu', 'Custom menu table must contain eight rows.');
  end
  definitions = struct('title', {}, 'items', {});
  for k = 1:8
    title = strtrim(char(data{k, 2}));
    if isempty(title) || length(title) > 7
      error('calculator:Ti:customMenuTitle', 'Custom menu titles must contain 1 to 7 characters.');
    end
    rawItems = strsplit(char(data{k, 3}), ';');
    items = {};
    for itemIndex = 1:numel(rawItems)
      item = rawItems{itemIndex};
      if ~isempty(strtrim(item))
        items{end + 1} = item;
      end
    end
    if isempty(items)
      error('calculator:Ti:customMenuItems', 'Each custom menu key requires at least one item.');
    end
    definitions(k).title = title;
    definitions(k).items = items;
  end
end
%=============================================================================
