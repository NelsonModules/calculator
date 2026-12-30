%=============================================================================
function ti92ZoomBoxGraphPoint(viewer, point)
  if ~isnumeric(point) || numel(point) ~= 2 || any(~isfinite(point))
    error('calculator:Ti:zoomBoxPoint', 'ZoomBox corners must be finite points.');
  end
  data = viewer.UserData;
  mainFigure = ti92PlotViewerMainFigure(viewer);
  if isempty(data.ZoomBoxFirst)
    data.ZoomBoxFirst = reshape(point, 1, 2);
    viewer.UserData = data;
    state = mainFigure.UserData;
    ti92SetControlText(state.controls.graphTraceLabel, 'ZoomBox: 2nd corner');
    mainFigure.UserData = state;
    return
  end
  first = data.ZoomBoxFirst;
  second = reshape(point, 1, 2);
  target = [sort([first(1) second(1)]) sort([first(2) second(2)])];
  if target(1) == target(2) || target(3) == target(4)
    error('calculator:Ti:zoomBoxArea', 'ZoomBox corners must define a nonzero area.');
  end
  data.ZoomBoxActive = false;
  data.ZoomBoxFirst = [];
  viewer.UserData = data;
  state = mainFigure.UserData;
  state.graphZoomPrevious = [state.controls.xMin.Value state.controls.xMax.Value ...
  state.controls.yMin.Value state.controls.yMax.Value];
  state.controls.xMin.Value = target(1);
  state.controls.xMax.Value = target(2);
  state.controls.yMin.Value = target(3);
  state.controls.yMax.Value = target(4);
  state.controls.graphEqual.Value = false;
  mainFigure.UserData = state;
  ti92Plot2DCallback(state.controls.graphExpression, []);
  state = mainFigure.UserData;
  state.controls.status.Text = ti92StatusText(state, 'ZOOM');
  ti92SetControlText(state.controls.graphTraceLabel, 'ZoomBox complete');
  mainFigure.UserData = state;
end
%=============================================================================
