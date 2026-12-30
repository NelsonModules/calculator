%=============================================================================
function ti92NewDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  rows = round(state.controls.dataRows.Value);
  columns = round(state.controls.dataColumns.Value);
  state.controls.dataTable.Data = zeros(rows, columns);
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataTable.ColumnSortable = true(1, columns);
  state.controls.dataStatus.Text = [num2str(rows), ' x ', num2str(columns)];
  state.controls.status.Text = ti92StatusText(state, 'DATA');
  fig . UserData = state;
end
%=============================================================================
