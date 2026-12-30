%=============================================================================
function ti92SolverToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSolverControls(state);
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ~ok || ~isnumeric(result) || isempty(result)
    if ok
      ti92SetSolverOutput(state.controls.solverOutput, ...
      'Only numeric results can be transferred.');
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  if isvector(result)
    result = result(:);
  end
  columns = size(result, 2);
  state.solverResult = result;
  state.controls.dataTable.Data = result;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(result, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'solution1';
  state.controls.dataType.Value = 'Data';
  state.controls.dataStatus.Text = 'Imported from Solver';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig.UserData = state;
end
%=============================================================================
