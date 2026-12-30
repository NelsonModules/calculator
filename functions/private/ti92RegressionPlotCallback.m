%=============================================================================
function ti92RegressionPlotCallback(source, kind)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  model = state.controls.statisticsFitModel.Value;
  [ok, text, fitted, residuals, curve, x, y, result] = ti92RegressionFitData( ...
  state.controls.statisticsX.Value, state.controls.statisticsY.Value, model, ...
  state.controls.statisticsFrequency.Value, state.controls.statisticsMask.Value);
  if ok
    command = ti92RegressionCommandId(model);
    state.lastStatisticsText = text;
    state.lastStatisticsResult = result;
    state.lastStatisticsValid = true;
    state = ti92StoreRegressionVariables(state, command, result, ...
    state.controls.statisticsX.Value, state.controls.statisticsY.Value, ...
    state.controls.statisticsFrequency.Value, state.controls.statisticsMask.Value);
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'statistics');
    cla(ax);
    if strcmp(kind, 'residuals')
      scatter(ax, x(:), residuals, 34, 'filled');
      hold(ax, 'on');
      plot(ax, [min(x(:)) max(x(:))], [0 0], '--', 'LineWidth', 1.2);
      hold(ax, 'off');
      ylabel(ax, 'Residual');
      title(ax, [char(model), ' residuals']);
    else
      scatter(ax, x(:), y(:), 34, 'filled');
      hold(ax, 'on');
      plot(ax, curve(:, 1), curve(:, 2), 'LineWidth', 1.8);
      hold(ax, 'off');
      ylabel(ax, 'Y');
      title(ax, [char(model), ' fit']);
    end
    xlabel(ax, 'X');
    grid(ax, 'on');
    state.controls.statisticsOutput.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'DATA');
    ti92RefreshPlotViewer(state, 'statistics');
  else
    state.controls.statisticsOutput.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
