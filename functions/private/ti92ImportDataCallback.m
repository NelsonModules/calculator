%=============================================================================
function ti92ImportDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [file, path] = uigetfile({'*.csv;*.txt', 'Delimited data'; '*.*', 'All files'}, ...
  'Import calculator data');
  if isequal(file, 0)
    return
  end
  try
    data = ti92ReadDataFile(fullfile(path, file));
    columns = size(data, 2);
    state.controls.dataTable.Data = data;
    state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
    state.controls.dataTable.ColumnEditable = true(1, columns);
    state.controls.dataTable.ColumnSortable = true(1, columns);
    state.controls.dataRows.Value = size(data, 1);
    state.controls.dataColumns.Value = columns;
    [~, name] = fileparts(file);
    state.controls.dataName.Value = name;
    state.controls.dataStatus.Text = ['Imported ', file];
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  catch e
    state.controls.dataStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
