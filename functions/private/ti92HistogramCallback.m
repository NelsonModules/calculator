%=============================================================================
function ti92HistogramCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    [x, y] = ti92PrepareStatisticsData(state.controls.statisticsX.Value, ...
    state.controls.statisticsY.Value, state.controls.statisticsFrequency.Value, ...
    state.controls.statisticsMask.Value, 'y');
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'statistics');
    cla(ax);
    histogram(ax, y(:));
    grid(ax, 'on');
    title(ax, 'Histogram');
    state.controls.status.Text = ti92StatusText(state, 'DATA');
    ti92RefreshPlotViewer(state, 'statistics');
  catch e
    state.controls.statisticsOutput.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
