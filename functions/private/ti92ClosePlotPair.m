%=============================================================================
function state = ti92ClosePlotPair(state, kind)
  viewerName = [kind, 'Figure'];
  rendererName = [kind, 'RenderFigure'];
  monitorName = [kind, 'ViewerMonitorTimer'];
  if isfield(state.controls, monitorName)
    ti92StopPlotMonitor(state.controls.(monitorName));
    state.controls.(monitorName) = [];
  end
  if isfield(state.controls, viewerName)
    viewer = state.controls.(viewerName);
    if ~isempty(viewer) && isgraphics(viewer)
      ti92StopPlotViewerTimer(viewer);
      delete(viewer);
    end
  end
  if isfield(state.controls, rendererName)
    renderer = state.controls.(rendererName);
    if ~isempty(renderer) && isgraphics(renderer)
      delete(renderer);
    end
  end
end

function ti92StopPlotMonitor(monitor)
  ti92StopTimer(monitor);
end
%=============================================================================
