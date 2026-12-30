%=============================================================================
function ti92RenderGraphDrawings(ax, objects, defaultRange)
  if isempty(objects)
    return
  end
  objects = ti92ValidateGraphDrawings(objects);
  hold(ax, 'on');
  for k = 1:numel(objects)
    object = objects(k);
    if startsWith(object.type, 'Pixel') && ~strcmp(object.type, 'PixelText')
      continue
    end
    color = ti92GraphDrawingRenderColor(object);
    lineStyle = ti92GraphDrawingLineStyle(object.style);
    ti92RenderGraphDrawing(ax, object, defaultRange, color, lineStyle);
  end
  hold(ax, 'off');
end

function ti92RenderGraphDrawing(ax, object, defaultRange, color, lineStyle)
  if strcmp(object.type, 'Line')
    a = eval(object.primary);
    b = eval(object.secondary);
    ti92DrawingPlot(ax, [a(1) b(1)], [a(2) b(2)], color, lineStyle);
  elseif strcmp(object.type, 'Circle')
    center = eval(object.primary);
    radius = eval(object.secondary);
    angle = linspace(0, 2 * pi, 241);
    ti92DrawingPlot(ax, center(1) + radius * cos(angle), ...
    center(2) + radius * sin(angle), color, lineStyle);
  elseif strcmp(object.type, 'Text')
    point = eval(object.primary);
    text(ax, point(1), point(2), object.secondary, 'Color', color, 'FontWeight', 'bold');
  elseif strcmp(object.type, 'Point')
    point = eval(object.primary);
    plot(ax, point(1), point(2), '.', 'Color', color, 'MarkerSize', 10);
  elseif strcmp(object.type, 'Horizontal')
    y = eval(object.primary);
    ti92DrawingPlot(ax, defaultRange, [y y], color, lineStyle);
  elseif strcmp(object.type, 'Vertical')
    x = eval(object.primary);
    ti92DrawingPlot(ax, [x x], ax.YLim, color, lineStyle);
  elseif strcmp(object.type, 'Slope')
    point = eval(object.primary);
    slope = eval(object.secondary);
    x = defaultRange;
    ti92DrawingPlot(ax, x, point(2) + slope * (x - point(1)), color, lineStyle);
  elseif strcmp(object.type, 'Tangent')
    ti92RenderTangent(ax, object, defaultRange, color, lineStyle);
  elseif strcmp(object.type, 'Parametric')
    ti92RenderParametric(ax, object, color, lineStyle);
  elseif strcmp(object.type, 'Polar')
    range = ti92DrawingRange(object.secondary, [0 2 * pi]);
    q = linspace(range(1), range(2), 600);
    r = ti92GraphVariableValues(object.primary, 'q', q);
    ti92DrawingPlot(ax, r .* cos(q), r .* sin(q), color, lineStyle);
  elseif strcmp(object.type, 'Shade')
    ti92RenderShade(ax, object, defaultRange, color);
  elseif strcmp(object.type, 'PixelText')
    point = eval(object.primary);
    x = defaultRange(1) + point(2) / 238 * diff(defaultRange);
    y = ax.YLim(2) - point(1) / 102 * diff(ax.YLim);
    text(ax, x, y, object.secondary, 'Color', color, ...
    'FontName', 'Consolas', 'FontSize', 8, 'VerticalAlignment', 'top');
  else
    range = ti92DrawingRange(object.secondary, defaultRange);
    x = linspace(range(1), range(2), 600);
    y = ti92GraphSampleValues(object.primary, x);
    if strcmp(object.type, 'Inverse')
      ti92DrawingPlot(ax, y, x, color, lineStyle);
    else
      ti92DrawingPlot(ax, x, y, color, lineStyle);
    end
  end
end

function ti92RenderTangent(ax, object, range, color, lineStyle)
  x0 = eval(object.secondary);
  step = max(1e-6, abs(x0) * 1e-6);
  values = ti92GraphSampleValues(object.primary, x0 + [-step 0 step]);
  slope = (values(3) - values(1)) / (2 * step);
  y = values(2) + slope * (range - x0);
  ti92DrawingPlot(ax, range, y, color, lineStyle);
end

function ti92RenderParametric(ax, object, color, lineStyle)
  parts = ti92SplitArguments(object.secondary, ';');
  range = [0 2 * pi];
  if numel(parts) > 1
    range = ti92DrawingRange(parts{2}, range);
  end
  t = linspace(range(1), range(2), 600);
  x = ti92GraphVariableValues(object.primary, 't', t);
  y = ti92GraphVariableValues(parts{1}, 't', t);
  ti92DrawingPlot(ax, x, y, color, lineStyle);
end

function ti92RenderShade(ax, object, defaultRange, color)
  parts = ti92SplitArguments(object.secondary, ';');
  range = defaultRange;
  if numel(parts) > 1
    range = ti92DrawingRange(parts{2}, range);
  end
  x = linspace(range(1), range(2), 400);
  lower = ti92GraphSampleValues(object.primary, x);
  upper = ti92GraphSampleValues(parts{1}, x);
  visible = lower < upper;
  lower(~visible) = NaN;
  upper(~visible) = NaN;
  fill(ax, [x fliplr(x)], [lower fliplr(upper)], color, ...
  'FaceAlpha', 0.20, 'EdgeColor', 'none', 'HandleVisibility', 'off');
end

function ti92DrawingPlot(ax, x, y, color, lineStyle)
  plot(ax, x, y, 'Color', color, 'LineStyle', lineStyle, ...
  'LineWidth', 1.5);
end

function range = ti92DrawingRange(expression, defaultRange)
  if isempty(strtrim(char(expression)))
    range = defaultRange;
  else
    range = eval(char(expression));
    range = range(1:2);
  end
end

function color = ti92GraphDrawingRenderColor(object)
  if object.mode == 0
    color = [1 1 1];
    return
  end
  names = {'Black', 'Blue', 'Red', 'Green', 'Magenta', 'Cyan', 'Orange'};
  colors = {[0.05 0.05 0.05], [0.10 0.35 0.80], [0.80 0.16 0.12], ...
  [0.08 0.55 0.25], [0.68 0.18 0.68], [0.00 0.58 0.64], [0.92 0.46 0.08]};
  index = find(strcmp(names, char(object.color)), 1);
  color = colors{index};
end

function style = ti92GraphDrawingLineStyle(name)
  names = {'Solid', 'Dashed', 'Dotted', 'Dash-dot'};
  values = {'-', '--', ':', '-.'};
  index = find(strcmp(names, char(name)), 1);
  style = values{index};
end
%=============================================================================
