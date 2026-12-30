%=============================================================================
function state = ti92DrawTraceMarker(state, x, y)
  if isfield(state.controls, 'graphTraceMarker') && ...
    ~isempty(state.controls.graphTraceMarker) && isgraphics(state.controls.graphTraceMarker)
    delete(state.controls.graphTraceMarker);
  end
  index = state.graphTraceIndex;
  ax = state.controls.graphAxes;
  hold(ax, 'on');
  state.controls.graphTraceMarker = plot(ax, x(index), y(index), ...
  'o', 'MarkerSize', 8, 'LineWidth', 2, 'Color', [0.75 0.1 0.1]);
  hold(ax, 'off');
  label = ti92TraceCoordinateLabel(state, x(index), y(index));
  ti92SetControlText(state.controls.graphTraceLabel, label);
  title(ax, label);
end

function label = ti92TraceCoordinateLabel(state, x, y)
  mode = 'Rect';
  if isfield(state, 'graphEnvironment')
    mode = state.graphEnvironment.coordinateMode;
  end
  if strcmp(mode, 'Off')
    label = sprintf('f%d', state.graphTraceFunction);
  elseif strcmp(mode, 'Polar')
    radius = hypot(x, y);
    angle = ti92AngleFromRadians(atan2(y, x), state.angleMode);
    label = sprintf('f%d  r=%.8g  theta=%.8g', ...
    state.graphTraceFunction, radius, angle);
  else
    label = sprintf('f%d  x=%.8g  y=%.8g', state.graphTraceFunction, x, y);
  end
end
%=============================================================================
