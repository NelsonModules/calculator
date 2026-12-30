%=============================================================================
function ti92StatisticsCommand(source, command)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state = ti92EnsureStatisticsState(state);
  [ok, text, result] = ti92StatisticsCalculate(state.controls.statisticsX.Value, ...
  state.controls.statisticsY.Value, command, ...
  state.controls.statisticsFrequency.Value, state.controls.statisticsMask.Value);
  state.controls.statisticsOutput.Text = text;
  if ok
    state.lastStatisticsText = text;
    state.lastStatisticsResult = result;
    state.lastStatisticsValid = true;
    if ~strcmp(command, 'summary')
      state = ti92StoreRegressionVariables(state, command, result, ...
      state.controls.statisticsX.Value, state.controls.statisticsY.Value, ...
      state.controls.statisticsFrequency.Value, state.controls.statisticsMask.Value);
    end
    state.controls.status.Text = ti92StatusText(state, 'DATA');
  else
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
