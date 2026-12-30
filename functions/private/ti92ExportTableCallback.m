%=============================================================================
function ti92ExportTableCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [state, ok, text, values, columns] = ti92CurrentTableData(state);
  if ~ok
    state.controls.tableMessage.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig . UserData = state;
    return
  end
  [file, path] = uiputfile({'*.csv', 'CSV table'}, 'Export function table', 'table.csv');
  if isequal(file, 0)
    return
  end
  try
    ti92WriteLabeledMatrixCsv(fullfile(path, file), columns, values);
    state.controls.tableMessage.Text = ['Exported ', file];
    state.controls.status.Text = ti92StatusText(state, 'TABLE');
  catch e
    state.controls.tableMessage.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
