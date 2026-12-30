%=============================================================================
function ti92MonitorPlotViewer(monitor, event, mainFigure, viewer, renderer, kind, filename)
  viewerAlive = ~isempty(viewer) && isgraphics(viewer);
  mainAlive = ~isempty(mainFigure) && isgraphics(mainFigure);
  if viewerAlive && mainAlive
    return
  end
  ti92DeletePlotMonitor(monitor);
  if viewerAlive
    delete(viewer);
  end
  if ~isempty(renderer) && isgraphics(renderer)
    delete(renderer);
  end
  ti92DeleteMonitoredPlotFile(filename);
  if mainAlive
    state = mainFigure.UserData;
    state = ti92ClearMonitoredPlotState(state, viewer, monitor, kind, filename);
    mainFigure.UserData = state;
  end
end

function ti92DeletePlotMonitor(monitor)
  ti92StopTimer(monitor);
end

function state = ti92ClearMonitoredPlotState(state, viewer, monitor, kind, filename)
  viewerName = [kind, 'Figure'];
  monitorName = [kind, 'ViewerMonitorTimer'];
  currentViewer = state.controls.(viewerName);
  if ~isempty(currentViewer) && ~isequal(currentViewer, viewer)
    return
  end
  state.controls.(viewerName) = [];
  state.controls.([kind, 'RenderFigure']) = [];
  state.controls.([kind, 'ImageControl']) = [];
  state.controls.([kind, 'Axes']) = [];
  if strcmp(kind, 'graph')
    state.controls.graphTraceLabel = [];
  end
  if isfield(state.controls, monitorName) && isequal(state.controls.(monitorName), monitor)
    state.controls.(monitorName) = [];
  end
  fileName = [kind, 'RenderFile'];
  if isfield(state, fileName) && strcmp(state.(fileName), filename)
    state = rmfield(state, fileName);
  end
end

function ti92DeleteMonitoredPlotFile(filename)
  tempRoot = ti92TempDirectory();
  if startsWith(filename, tempRoot) && isfile(filename)
    delete(filename);
  end
end
%=============================================================================
