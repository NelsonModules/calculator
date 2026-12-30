%=============================================================================
function ti92ProbabilityPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  mode = state.controls.probabilityMode.Value;
  [ok, text, x, y, discrete] = ti92ProbabilityPlotData(mode, ...
  state.controls.probabilityP1.Value, state.controls.probabilityP2.Value);
  if ok
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'statistics');
    cla(ax);
    if discrete
      stem(ax, x, y);
    else
      plot(ax, x, y, 'LineWidth', 1.7);
    end
    grid(ax, 'on');
    [distribution, operation] = ti92ProbabilityModeSpec(mode);
    if strcmp(operation, 'inv')
      xlabel(ax, 'p');
      ylabel(ax, 'Quantile');
    else
      xlabel(ax, 'x');
      ylabel(ax, 'Probability');
    end
    title(ax, char(mode));
    state.controls.probabilityOutput.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'PROB');
    ti92RefreshPlotViewer(state, 'statistics');
  else
    state.controls.probabilityOutput.Text = text;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
