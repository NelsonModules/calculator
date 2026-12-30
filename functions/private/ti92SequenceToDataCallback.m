%=============================================================================
function ti92SequenceToDataCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSequenceControls(state);
  state.controls.sequenceOutput.Value = ti92SplitLines(text);
  if ~ok || isempty(result) || ~isnumeric(result)
    if ok
      state.controls.sequenceOutput.Value = {'Only numeric results can be transferred.'};
    end
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  values = result;
  if isvector(values)
    values = values(:);
  end
  columns = size(values, 2);
  state.sequenceResult = result;
  state.controls.dataTable.Data = values;
  state.controls.dataTable.ColumnName = ti92DataColumnNames(columns);
  state.controls.dataTable.ColumnEditable = true(1, columns);
  state.controls.dataRows.Value = size(values, 1);
  state.controls.dataColumns.Value = columns;
  state.controls.dataName.Value = 'sequence1';
  state.controls.dataType.Value = 'Data';
  state.controls.dataStatus.Text = 'Imported from Sequences';
  state = ti92ShowApplication(state, state.controls.dataTab, 'DATA');
  fig.UserData = state;
end
%=============================================================================
