%=============================================================================
function [state, ok, text, values, columns] = ti92CurrentTableData(state)
  values = state.tableData;
  columns = state.controls.tableOutput.ColumnName;
  if ~isempty(values) && isfield(state, 'tableGraphMode') && ...
      strcmp(state.tableGraphMode, state.graphMode)
    ok = true;
    text = [num2str(size(values, 1)), ' table rows'];
    return
  end
  values = [];
  if strcmp(state.controls.tableMode.Value, 'Manual')
    ok = false;
    text = 'Add at least one x value to the manual table.';
    return
  end
  [state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
end
%=============================================================================
