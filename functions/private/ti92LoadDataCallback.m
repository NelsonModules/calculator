%=============================================================================
function ti92LoadDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  name = strtrim(char(state.controls.dataName.Value));
  try
    value = evalin('base', name);
    if ~(isnumeric(value) || islogical(value) || iscell(value)) || ndims(value) > 2
      error('calculator:Ti:dataTypeDataVariableTwoDimensional', 'Data variable must be a two-dimensional array.');
    end
    if isvector(value)
      value = value(:);
      state.controls.dataType.Value = 'List';
    else
      state.controls.dataType.Value = 'Matrix';
    end
    columns = size(value, 2);
    state.controls.dataTable.Data = value;
    state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
    state.controls.dataTable.ColumnEditable = true(1, columns);
    state.controls.dataTable.ColumnSortable = true(1, columns);
    state.controls.dataRows.Value = size(value, 1);
    state.controls.dataColumns.Value = columns;
    state.controls.dataStatus.Text = ['Loaded ', name];
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  catch e
    state.controls.dataStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
