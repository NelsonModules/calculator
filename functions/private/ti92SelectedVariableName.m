%=============================================================================
function name = ti92SelectedVariableName(state)
  name = '';
  if isempty(state.variableViewNames)
    return
  end
  items = state.controls.variableList.Items;
  index = find(strcmp(items, char(state.controls.variableList.Value)), 1);
  if ~isempty(index) && index <= numel(state.variableViewNames)
    name = state.variableViewNames{index};
  end
end
%=============================================================================
