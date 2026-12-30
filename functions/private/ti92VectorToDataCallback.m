%=============================================================================
function ti92VectorToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateVectorControls(state);
  state.controls.vectorOutput.Value = ti92SplitLines(text);
  if ~ok || isempty(result) || ~isnumeric(result)
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig . UserData = state;
    return
  end
  if isvector(result)
    values = result(:);
  else
    values = result;
  end
  columns = size(values, 2);
  state.vectorResult = result;
  state.controls.dataTable.Data = values;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'vector1';
  if columns == 1
    state.controls.dataType.Value = 'List';
  else
    state.controls.dataType.Value = 'Data';
  end
  state.controls.dataStatus.Text = 'Imported from Vector / Complex';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig . UserData = state;
end
%=============================================================================
