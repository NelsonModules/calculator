%=============================================================================
function ti92MatrixPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result, A] = ti92EvaluateMatrixControls(state);
  state.controls.matrixOutput.Value = ti92SplitLines(text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  try
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    operation = char(state.controls.matrixOperation.Value);
    ti92DrawMatrixResult(ax, A, result, operation);
    title(ax, ['Matrix - ', operation]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.matrixResult = result;
    state.controls.status.Text = ti92StatusText(state, 'MAT');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.matrixOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
