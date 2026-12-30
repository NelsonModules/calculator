%=============================================================================
function ti92FormulaDataCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [ok, text, data] = ti92ApplyDataFormula(state.controls.dataTable.Data, ...
  2, state.controls.dataFormula.Value);
  if ok
    state.controls.dataTable.Data = data;
    state.controls.dataTable.ColumnName = ti92DataColumnNames(size(data, 2));
    state.controls.dataStatus.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  else
    state.controls.dataStatus.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
