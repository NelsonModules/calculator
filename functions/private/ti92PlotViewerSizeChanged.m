%=============================================================================
function ti92PlotViewerSizeChanged(viewer, event)
  if isempty(viewer) || ~isgraphics(viewer)
    return
  end
  data = viewer.UserData;
  if ~isstruct(data) || data.ResizeBusy
    return
  end
  target = ti92ConstrainPlotViewer(viewer.Position, data.Kind);
  if any(abs(viewer.Position - target) > 0.5)
    data.ResizeBusy = true;
    viewer.UserData = data;
    viewer.Position = target;
    data = viewer.UserData;
    data.ResizeBusy = false;
  end
  viewer.UserData = data;
  ti92LayoutPlotViewer(viewer);
  ti92RestartPlotViewerTimer(viewer);
end

function position = ti92ConstrainPlotViewer(position, kind)
  if strcmp(kind, 'graph')
    minimum = [680 420];
  elseif strcmp(kind, 'surface')
    minimum = [620 400];
  else
    minimum = [480 320];
  end
  screen = get(0, 'ScreenSize');
  if numel(screen) >= 4 && all(screen(3:4) > 1)
    minimum = min(minimum, screen(3:4) - 40);
  end
  position(3:4) = max(position(3:4), minimum);
  position = ti92FitPositionToScreen(position);
end

function ti92RestartPlotViewerTimer(viewer)
  data = viewer.UserData;
  resizeTimer = data.ResizeTimer;
  if ~isempty(resizeTimer) && isvalid(resizeTimer)
    stop(resizeTimer);
    start(resizeTimer);
    return
  end
  resizeTimer = timer('ExecutionMode', 'singleShot', 'StartDelay', 0.08, ...
  'ObjectVisibility', 'off', 'Tag', 'ti92PlotViewerResizeTimer', ...
  'TimerFcn', {@ti92SafeTimerCallback, @ti92CommitPlotViewerResize, viewer});
  data.ResizeTimer = resizeTimer;
  viewer.UserData = data;
  start(resizeTimer);
end
%=============================================================================
