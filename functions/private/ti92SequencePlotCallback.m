%=============================================================================
function ti92SequencePlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  [ok, text, result, nValues, terms] = ti92EvaluateSequenceControls(state);
  state.controls.sequenceOutput.Value = ti92SplitLines(text);
  if ~ok
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
    fig.UserData = state;
    return
  end
  try
    operation = char(state.controls.sequenceOperation.Value);
    [xValues, yValues, label] = ...
    ti92SequencePlotData(result, operation, nValues, terms);
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    stem(ax, nValues, terms, 'Color', [0.55 0.62 0.58]);
    if ~strcmp(operation, 'Terms') || ...
      any(abs(xValues - nValues(:)) > 0) || any(abs(yValues - terms(:)) > 0)
      hold(ax, 'on');
      plot(ax, xValues, yValues, '-o', 'LineWidth', 1.6, ...
      'MarkerSize', 3, 'Color', [0.08 0.28 0.18]);
      hold(ax, 'off');
    end
    grid(ax, 'on');
    xlabel(ax, 'n');
    ylabel(ax, 'u(n)');
    title(ax, ['Sequence - ', label]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.sequenceResult = result;
    state.controls.status.Text = ti92StatusText(state, 'SEQ');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.sequenceOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig.UserData = state;
end
%=============================================================================
