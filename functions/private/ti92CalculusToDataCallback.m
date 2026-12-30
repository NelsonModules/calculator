%=============================================================================
function ti92CalculusToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateCalculusControls(state);
  state.controls.calculusOutput.Value = ti92SplitLines(text);
  if ~ok || ~isnumeric(result) || isempty(result)
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  if isvector(result)
    result = result(:);
  end
  columns = size(result, 2);
  state.calculusResult = result;
  state.controls.dataTable.Data = result;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(result, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'calculus1';
  state.controls.dataType.Value = 'Data';
  state.controls.dataStatus.Text = 'Imported from Numeric Calculus';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig.UserData = state;
end
%=============================================================================
