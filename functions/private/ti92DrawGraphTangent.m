%=============================================================================
function state = ti92DrawGraphTangent(state, point)
  if ~isfield(state.controls, 'graphAxes') || ...
      isempty(state.controls.graphAxes) || ~isgraphics(state.controls.graphAxes)
    return
  end
  if isfield(state.controls, 'graphTangentLine') && ...
      ~isempty(state.controls.graphTangentLine) && isgraphics(state.controls.graphTangentLine)
    delete(state.controls.graphTangentLine);
  end
  ax = state.controls.graphAxes;
  limits = xlim(ax);
  y = point(2) + point(3) * (limits - point(1));
  hold(ax, 'on');
  state.controls.graphTangentLine = plot(ax, limits, y, '--', ...
  'LineWidth', 1.5, 'Color', [0.75 0.1 0.1], 'DisplayName', 'Tangent');
  hold(ax, 'off');
  title(ax, sprintf('Tangent at x = %.8g, slope = %.8g', point(1), point(3)));
  ti92RefreshPlotViewer(state, 'graph');
end
%=============================================================================
