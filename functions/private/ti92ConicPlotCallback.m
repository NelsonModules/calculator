%=============================================================================
function ti92ConicPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  try
    coefficients = ti92ConicVector(state.controls.conicCoefficients.Value, 6, ...
    'Coefficients');
    analysis = ti92ConicAnalyze(coefficients);
    points = ti92ConicSample(analysis, 401);
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    limits = ti92ConicPlotLimits(points, analysis);
    hold(ax, 'on');
    plot(ax, points(:, 1), points(:, 2), 'LineWidth', 1.8, ...
    'Color', [0.08 0.28 0.18]);
    ti92DrawConicLandmarks(ax, analysis, limits);
    hold(ax, 'off');
    axis(ax, 'equal');
    xlim(ax, limits(1:2));
    ylim(ax, limits(3:4));
    grid(ax, 'on');
    title(ax, ['Conics - ', analysis.type]);
    drawnow();
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.conicResult = analysis;
    state.controls.conicOutput.Value = {['Rendered ', analysis.type, '.']};
    state.controls.status.Text = ti92StatusText(state, 'CONIC');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.conicOutput.Value = ti92SplitLines(e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end

function limits = ti92ConicPlotLimits(points, analysis)
  finitePoints = points(all(isfinite(points), 2), :);
  if isempty(finitePoints)
    origin = [0 0];
    if ~isempty(analysis.center)
      origin = analysis.center;
    elseif ~isempty(analysis.vertex)
      origin = analysis.vertex;
    end
    limits = origin([1 1 2 2]) + [-5 5 -5 5];
    return
  end
  minimum = min(finitePoints, [], 1);
  maximum = max(finitePoints, [], 1);
  span = max(maximum - minimum, [2 2]);
  margin = 0.12 * span;
  limits = [minimum(1) - margin(1), maximum(1) + margin(1), ...
    minimum(2) - margin(2), maximum(2) + margin(2)];
end

function ti92DrawConicLandmarks(ax, analysis, limits)
  if ~isempty(analysis.center)
    plot(ax, analysis.center(1), analysis.center(2), 'x', ...
    'MarkerSize', 8, 'LineWidth', 1.5, 'Color', [0.75 0.15 0.12]);
  elseif ~isempty(analysis.vertex)
    plot(ax, analysis.vertex(1), analysis.vertex(2), 'x', ...
    'MarkerSize', 8, 'LineWidth', 1.5, 'Color', [0.75 0.15 0.12]);
  end
  if ~isempty(analysis.foci)
    plot(ax, analysis.foci(:, 1), analysis.foci(:, 2), 'd', ...
    'MarkerSize', 7, 'LineWidth', 1.2, 'Color', [0.75 0.50 0.05]);
  end
  ti92DrawConicLines(ax, analysis.asymptotes, limits, '--', [0.28 0.32 0.36]);
  ti92DrawConicLines(ax, analysis.directrices, limits, ':', [0.45 0.25 0.12]);
end

function ti92DrawConicLines(ax, lines, limits, style, color)
  for k = 1:size(lines, 1)
    points = ti92ConicLinePoints(lines(k, :), limits);
    if ~isempty(points)
      plot(ax, points(:, 1), points(:, 2), style, ...
      'LineWidth', 1.0, 'Color', color);
    end
  end
end
%=============================================================================
