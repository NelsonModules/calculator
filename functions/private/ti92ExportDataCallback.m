%=============================================================================
function ti92ExportDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  defaultName = [char(state.controls.dataName.Value), '.csv'];
  [file, path] = uiputfile({'*.csv', 'CSV data'; '*.txt', 'Delimited data'}, ...
  'Export calculator data', defaultName);
  if isequal(file, 0)
    return
  end
  try
    ti92WriteDataFile(fullfile(path, file), state.controls.dataTable.Data);
    state.controls.dataStatus.Text = ['Exported ', file];
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  catch e
    state.controls.dataStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
