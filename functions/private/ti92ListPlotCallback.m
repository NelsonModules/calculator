%=============================================================================
function ti92ListPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  [ok, text, result] = ti92EvaluateListControls(state.controls);
  try
    if ~ok
      error('calculator:Ti:listPlot', text);
    end
    if isempty(result)
      error('calculator:Ti:listPlotListResultEmpty', 'The list result is empty.');
    elseif isscalar(result)
      error('calculator:Ti:listPlotScalarListResultCannot', 'A scalar list result cannot be plotted.');
    end
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'statistics');
    cla(ax);
    if ~isvector(result) && size(result, 2) == 2
      plot(ax, result(:, 1), result(:, 2), '-o', 'LineWidth', 1.5);
      xlabel(ax, 'Value');
      ylabel(ax, 'Result');
    else
      values = result(:);
      stem(ax, 1:numel(values), values, 'LineWidth', 1.3);
      xlabel(ax, 'Index');
      ylabel(ax, 'Value');
    end
    grid(ax, 'on');
    title(ax, char(state.controls.listOperation.Value));
    state.listResult = result;
    state.controls.listOutput.Value = ti92SplitLines(text);
    state.controls.status.Text = ti92StatusText(state, 'LIST');
    ti92RefreshPlotViewer(state, 'statistics');
  catch e
    state.controls.listOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
