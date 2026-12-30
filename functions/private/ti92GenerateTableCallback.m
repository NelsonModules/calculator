%=============================================================================
function ti92GenerateTableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [state, ok, text, values, columns] = ti92GenerateGraphModeTable(state);
  if ok
    state.tableData = values;
    state.controls.tableOutput.Data = values;
    state.controls.tableOutput.ColumnName = columns;
    state.controls.tableOutput.ColumnSortable = true(1, numel(columns));
    state.controls.tableMessage.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'TABLE');
  else
    state.controls.tableMessage.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
