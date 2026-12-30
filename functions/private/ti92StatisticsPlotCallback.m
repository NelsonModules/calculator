%=============================================================================
function ti92StatisticsPlotCallback(source, kind)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  try
    if strcmp(kind, 'scatter')
      mode = 'pair';
    else
      mode = 'y';
    end
    [x, y] = ti92PrepareStatisticsData(state.controls.statisticsX.Value, ...
    state.controls.statisticsY.Value, state.controls.statisticsFrequency.Value, ...
    state.controls.statisticsMask.Value, mode);
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'statistics');
    cla(ax);
    if strcmp(kind, 'scatter')
      scatter(ax, x(:), y(:), 34, 'filled');
      title(ax, 'Scatter plot');
      xlabel(ax, 'X');
      ylabel(ax, 'Y');
    else
      boxchart(ax, y(:));
      title(ax, 'Box plot');
      ylabel(ax, 'Y');
    end
    grid(ax, 'on');
    state.controls.status.Text = ti92StatusText(state, 'DATA');
    ti92RefreshPlotViewer(state, 'statistics');
  catch e
    state.controls.statisticsOutput.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
