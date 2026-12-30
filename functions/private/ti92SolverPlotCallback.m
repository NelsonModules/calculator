%=============================================================================
function ti92SolverPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateSolverControls(state);
  ti92SetSolverOutput(state.controls.solverOutput, text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  try
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    operation = char(state.controls.solverOperation.Value);
    ti92DrawSolverResult(ax, state, result, operation);
    title(ax, ['Solver - ', operation]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.solverResult = result;
    state.controls.status.Text = ti92StatusText(state, 'SOLVE');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    ti92SetSolverOutput(state.controls.solverOutput, e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
