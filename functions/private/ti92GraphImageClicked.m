%=============================================================================
function ti92GraphImageClicked(source, event)
  viewer = ancestor(source, 'figure');
  if isempty(viewer) || ~isgraphics(viewer)
    return
  end
  data = viewer.UserData;
  if ~isstruct(data) || ~isfield(data, 'ZoomBoxActive') || ~data.ZoomBoxActive
    return
  end
  mainFigure = ti92PlotViewerMainFigure(viewer);
  if isempty(mainFigure) || ~isgraphics(mainFigure)
    return
  end
  state = mainFigure.UserData;
  point = ti92ViewerGraphPoint(viewer, source, state.controls.graphAxes);
  if isempty(point)
    ti92SetControlText(state.controls.graphTraceLabel, ...
    'ZoomBox: click inside graph axes');
    return
  end
  ti92ZoomBoxGraphPoint(viewer, point);
end

function point = ti92ViewerGraphPoint(viewer, imageControl, ax)
  point = [];
  cursor = viewer.CurrentPoint;
  cursor = cursor(1, 1:2) - imageControl.Position(1:2);
  imageSize = imageControl.Position(3:4);
  renderer = ancestor(ax, 'figure');
  renderSize = renderer.Position(3:4);
  oldUnits = ax.Units;
  ax.Units = 'pixels';
  axesPosition = ax.Position;
  ax.Units = oldUnits;
  rendered = cursor .* renderSize ./ imageSize;
  relative = (rendered - axesPosition(1:2)) ./ axesPosition(3:4);
  if any(relative < 0) || any(relative > 1)
    return
  end
  xLimits = xlim(ax);
  yLimits = ylim(ax);
  point = [xLimits(1) + relative(1) * diff(xLimits), ...
  yLimits(1) + relative(2) * diff(yLimits)];
end
%=============================================================================
