%=============================================================================
function ti92ListSendToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateListControls(state.controls);
  if ~ok
    state.controls.listOutput.Value = ti92SplitLines(text);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig . UserData = state;
    return
  end
  if isempty(result)
    state.controls.listOutput.Value = {'The list result is empty.'};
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
  state.listResult = result;
  state.controls.dataTable.Data = values;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'list1';
  if columns == 1
    state.controls.dataType.Value = 'List';
  else
    state.controls.dataType.Value = 'Data';
  end
  state.controls.dataStatus.Text = 'Imported from Lists';
  state.controls.listOutput.Value = ti92SplitLines(text);
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig . UserData = state;
end
%=============================================================================
