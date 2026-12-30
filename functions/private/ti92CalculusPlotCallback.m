%=============================================================================
function ti92CalculusPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result] = ti92EvaluateCalculusControls(state);
  state.controls.calculusOutput.Value = ti92SplitLines(text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  try
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    operation = char(state.controls.calculusOperation.Value);
    ti92DrawCalculusResult(ax, state, result, operation);
    title(ax, ['Calculus - ', operation]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.calculusResult = result;
    state.controls.status.Text = ti92StatusText(state, 'CALC');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.calculusOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
