%=============================================================================
function ti92ManualTableCallback(source, action)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  if strcmp(action, 'clear')
    state = ti92ClearTableValues(state, 'Manual table cleared.');
    state.controls.status.Text = ti92StatusText(state, 'TABLE');
  else
    [state, ok, text, values, columns] = ti92ManualGraphTableData(state);
    state.controls.tableMessage.Text = text;
    if ok
      state.tableData = values;
      state.controls.tableOutput.Data = values;
      state.controls.tableOutput.ColumnName = columns;
      state.controls.tableOutput.ColumnSortable = true(1, numel(columns));
      state.controls.status.Text = ti92StatusText(state, 'TABLE');
    else
      state.controls.status.Text = ti92StatusText(state, 'ERROR');
    end
  end
  fig.UserData = state;
end
%=============================================================================
