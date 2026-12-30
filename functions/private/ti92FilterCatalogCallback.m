%=============================================================================
function ti92FilterCatalogCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  query = lower(strtrim(char(source.Value)));
  matches = {};
  for k = 1:numel(state.catalogAllItems)
    item = state.catalogAllItems{k};
    if isempty(query) || contains(lower(item), query)
      matches{end + 1} = item;
    end
  end
  if isempty(matches)
    matches = {'(no match)'};
  end
  state.controls.catalog.Items = matches;
  state.controls.catalog.Value = matches{1};
  state.controls.catalogInfo.Value = ti92SplitLines(ti92CatalogDescription(matches{1}));
  fig . UserData = state;
end
%=============================================================================
