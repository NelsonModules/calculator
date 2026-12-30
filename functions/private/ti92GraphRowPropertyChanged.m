%=============================================================================
function ti92GraphRowPropertyChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  data = state.controls.graphFunctionTable.Data;
  row = min(size(data, 1), max(1, round(state.controls.graphFunctionRow.Value)));
  data{row, 1} = state.controls.graphRowEnabled.Value;
  data{row, 4} = state.controls.graphStyle.Value;
  state.controls.graphFunctionTable.Data = data;
  state.controls.status.Text = ti92StatusText(state, 'GRAPH');
  fig.UserData = state;
end
%=============================================================================
