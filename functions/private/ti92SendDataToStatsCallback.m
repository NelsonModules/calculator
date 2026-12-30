%=============================================================================
function ti92SendDataToStatsCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    data = state.controls.dataTable.Data;
    if ~isnumeric(data) || isempty(data)
      error('calculator:Ti:dataStatsType', 'Statistics require numeric data.');
    end
    state.controls.statisticsX.Value = mat2str(data(:, 1)');
    if size(data, 2) >= 2
      state.controls.statisticsY.Value = mat2str(data(:, 2)');
    else
      state.controls.statisticsY.Value = mat2str(data(:, 1)');
    end
    state.controls.statisticsFrequency.Value = '[]';
    state.controls.statisticsMask.Value = '[]';
    state = ti92ShowApplication(state, state.controls.statisticsTab, 'DATA');
  catch e
    state.controls.dataStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
