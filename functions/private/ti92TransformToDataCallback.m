%=============================================================================
function ti92TransformToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result, xValues] = ti92EvaluateTransformControls(state);
  state.controls.transformOutput.Value = ti92SplitLines(text);
  if ~ok || ~isnumeric(result) || isempty(result)
    if ok
      state.controls.transformOutput.Value = {'Only numeric results can be transferred.'};
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  values = ti92TransformDataColumns(result, xValues);
  columns = size(values, 2);
  state.transformResult = result;
  state.controls.dataTable.Data = values;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'transform1';
  state.controls.dataType.Value = 'Data';
  state.controls.dataStatus.Text = 'Imported from Transforms';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig.UserData = state;
end

function values = ti92TransformDataColumns(result, xValues)
  result = result(:);
  if isempty(xValues)
    xValues = (0:numel(result) - 1).';
  else
    xValues = xValues(:);
  end
  if isreal(result)
    values = [xValues result];
  else
    values = [xValues real(result) imag(result)];
  end
end
%=============================================================================
