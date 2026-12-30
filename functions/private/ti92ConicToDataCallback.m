%=============================================================================
function ti92ConicToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateConicControls(state);
  state.controls.conicOutput.Value = ti92SplitLines(text);
  if ~ok || isempty(result) || ~isnumeric(result)
    if ok
      state.controls.conicOutput.Value = {'Only numeric results can be transferred.'};
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig . UserData = state;
    return
  end
  values = result;
  if isvector(values)
    values = values(:);
  end
  columns = size(values, 2);
  state.conicResult = result;
  state.controls.dataTable.Data = values;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'conic1';
  state.controls.dataType.Value = 'Data';
  state.controls.dataStatus.Text = 'Imported from Conics';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig . UserData = state;
end
%=============================================================================
