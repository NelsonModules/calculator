%=============================================================================
function ti92AdvancedPlotCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  mode = char(state.controls.advancedGraphMode.Value);
  expr1 = char(state.controls.advancedExpression1.Value);
  expr2 = char(state.controls.advancedExpression2.Value);
  first = state.controls.advancedStart.Value;
  last = state.controls.advancedEnd.Value;
  renderText = ['Rendered ', mode, ' graph.'];
  sampleData = [];
  try
    [state, ax] = ti92EnsurePlotAxes(fig, state, 'graph');
    cla(ax);
    if strcmp(mode, 'Parametric')
      t = linspace(first, last, 800);
      x = eval(expr1);
      y = eval(expr2);
      plot(ax, x, y, 'LineWidth', 1.6);
      sampleData = [t(:), x(:), y(:)];
    elseif strcmp(mode, 'Polar')
      t = linspace(first, last, 800);
      r = eval(expr1);
      plot(ax, r .* cos(t), r .* sin(t), 'LineWidth', 1.6);
      sampleData = [t(:), r(:), r(:) .* cos(t(:)), r(:) .* sin(t(:))];
    elseif strcmp(mode, 'Sequence')
      [ok, message, n, y] = ti92SequenceData(expr1, expr2, first, last);
      ti92RequireAdvancedResult(ok, message);
      renderText = [message, ' ', renderText];
      stem(ax, n, y);
      sampleData = [n(:), y(:)];
    elseif strcmp(mode, 'ODE')
      method = char(state.controls.advancedOdeMethod.Value);
      steps = state.controls.advancedOdeSteps.Value;
      [ok, message, t, y] = ti92OdeData(expr1, expr2, first, last, method, steps);
      ti92RequireAdvancedResult(ok, message);
      renderText = [message, ' ', renderText];
      if state.controls.advancedOdeField.Value && size(y, 2) == 1
        yLimits = ti92OdeYLimits(y);
        [fieldOk, fieldText, tg, yg, dt, dy] = ...
        ti92DirectionFieldData(expr1, [first last], yLimits, 15);
        ti92RequireAdvancedResult(fieldOk, fieldText);
        quiver(ax, tg, yg, dt, dy, 0.45, 'Color', [0.55 0.62 0.48]);
        hold(ax, 'on');
        plot(ax, t, y, 'LineWidth', 1.8, 'Color', [0.08 0.25 0.18]);
        hold(ax, 'off');
        ylim(ax, yLimits);
      else
        plot(ax, t, y, 'LineWidth', 1.6);
      end
      sampleData = [t(:), y];
    else
      values = linspace(first, last, 180);
      [x, y] = meshgrid(values, values);
      z = eval(expr1);
      if strcmp(mode, 'Implicit')
        contour(ax, x, y, z, [0 0], 'LineWidth', 1.8);
      else
        levels = ti92ContourLevels(expr2);
        contour(ax, x, y, z, levels);
        colorbar(ax);
      end
      sampleData = [x(:), y(:), z(:)];
    end
    forceEqual = any(strcmp(mode, {'Polar', 'Implicit'}));
    ti92ApplyGraphFormat(ax, state, forceEqual);
    if strcmp(mode, 'ODE')
      title(ax, ['ODE - ', method]);
    else
      title(ax, mode);
    end
    state.graphOriginalXLim = xlim(ax);
    state.graphOriginalYLim = ylim(ax);
    state.graphSampleData = sampleData;
    state.controls.advancedOutput.Text = renderText;
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    state.controls.advancedOutput.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end

function levels = ti92ContourLevels(expression)
  if isempty(strtrim(char(expression)))
    levels = 18;
    return
  end
  levels = eval(char(expression));
  if ~isnumeric(levels) || isempty(levels) || any(~isfinite(levels(:)))
    error('calculator:Ti:contourLevelsContourLevelsFiniteScalar', 'Contour levels must be a finite scalar or numeric vector.');
  end
  if isscalar(levels) && (levels < 1 || levels ~= round(levels))
    error('calculator:Ti:contourLevelsScalarContourLevelCount', 'A scalar contour level count must be a positive integer.');
  end
  levels = reshape(levels, 1, []);
end

function ti92RequireAdvancedResult(ok, message)
  if ~ok
    error('calculator:Ti:advancedGraph', message);
  end
end

function limits = ti92OdeYLimits(y)
  minimum = min(y(:));
  maximum = max(y(:));
  span = maximum - minimum;
  if span == 0
    span = max(1, abs(minimum));
  end
  margin = 0.15 * span;
  limits = [minimum - margin maximum + margin];
end
%=============================================================================
