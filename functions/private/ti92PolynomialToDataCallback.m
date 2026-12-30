%=============================================================================
function ti92PolynomialToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluatePolynomialControls(state);
  state.controls.polynomialOutput.Value = ti92SplitLines(text);
  if ~ok || isempty(result) || ~isnumeric(result)
    if ok
      state.controls.polynomialOutput.Value = { ...
      'Quotient/remainder results cannot be transferred directly.'};
    end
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
  state.polynomialResult = result;
  state.controls.dataTable.Data = values;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'poly1';
  if columns == 1
    state.controls.dataType.Value = 'List';
  else
    state.controls.dataType.Value = 'Data';
  end
  state.controls.dataStatus.Text = 'Imported from Polynomial';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig . UserData = state;
end
%=============================================================================
