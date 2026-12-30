%=============================================================================
function ti92TransformPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result, xValues, plotLabel] = ti92EvaluateTransformControls(state);
  state.controls.transformOutput.Value = ti92SplitLines(text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  try
    [xValues, yValues, yLabel] = ti92TransformPlotData(result, xValues, plotLabel);
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    plot(ax, xValues, yValues, '-o', 'LineWidth', 1.5, ...
    'MarkerSize', 4, 'Color', [0.08 0.28 0.18]);
    grid(ax, 'on');
    xlabel(ax, ti92TransformXAxis(plotLabel));
    ylabel(ax, yLabel);
    title(ax, ['Transform - ', plotLabel]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.transformResult = result;
    state.controls.status.Text = ti92StatusText(state, 'XFORM');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.transformOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end

function label = ti92TransformXAxis(operation)
  if any(strcmp(operation, {'one-sided spectrum', 'windowed spectrum', ...
      'spectral summary'}))
    label = 'Frequency (Hz)';
  elseif any(strcmp(operation, {'cross-correlation', 'autocorrelation'}))
    label = 'Lag';
  else
    label = 'Index';
  end
end
%=============================================================================
