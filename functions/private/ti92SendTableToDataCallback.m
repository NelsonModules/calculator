%=============================================================================
function ti92SendTableToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [state, ok, text, values, columns] = ti92CurrentTableData(state);
  if ~ok
    state.controls.tableMessage.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  else
    state.tableData = values;
    state.controls.dataTable.Data = values;
    state.controls.dataTable.ColumnName = columns;
    state.controls.dataTable.ColumnEditable = true(1, numel(columns));
    state.controls.dataRows.Value = size(values, 1);
    state.controls.dataColumns.Value = numel(columns);
    state.controls.dataName.Value = 'table1';
    state.controls.dataStatus.Text = 'Imported from table';
    state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  end
  fig . UserData = state;
end
%=============================================================================
