%=============================================================================
function names = ti92SelectedLinkNames(state)
  names = {};
  data = state.controls.linkTable.Data;
  for k = 1:size(data, 1)
    selected = false;
    try
      selected = logical(data{k, 1});
    catch
    end
    if selected && k <= numel(state.linkViewNames)
      names{end + 1} = state.linkViewNames{k};
    end
  end
end
%=============================================================================
