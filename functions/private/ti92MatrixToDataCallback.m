%=============================================================================
function ti92MatrixToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateMatrixControls(state);
  state.controls.matrixOutput.Value = ti92SplitLines(text);
  if ~ok || ~isnumeric(result) || isempty(result)
    if ok
      state.controls.matrixOutput.Value = {'Only numeric results can be transferred.'};
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  if isvector(result)
    result = result(:);
  end
  columns = size(result, 2);
  state.matrixResult = result;
  state.controls.dataTable.Data = result;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(result, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'matrix1';
  state.controls.dataType.Value = 'Matrix';
  state.controls.dataStatus.Text = 'Imported from Matrix';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig.UserData = state;
end
%=============================================================================
