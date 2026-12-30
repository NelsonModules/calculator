%=============================================================================
function ti92OdeAnalysisPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result, tValues, yValues] = ti92EvaluateOdeAnalysisControls(state);
  state.controls.odeAnalysisOutput.Value = ti92SplitLines(text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  try
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    operation = char(state.controls.odeAnalysisOperation.Value);
    ti92DrawOdeAnalysis(ax, state, operation, result, tValues, yValues);
    grid(ax, 'on');
    title(ax, ['ODE - ', operation]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.odeAnalysisResult = result;
    state.controls.status.Text = ti92StatusText(state, 'ODE');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.odeAnalysisOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
