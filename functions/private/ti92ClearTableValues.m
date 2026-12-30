%=============================================================================
function state = ti92ClearTableValues(state, message)
  state.tableData = [];
  columns = state.controls.tableOutput.ColumnName;
  state.controls.tableOutput.Data = zeros(0, numel(columns));
  state.controls.tableMessage.Text = message;
end
%=============================================================================
