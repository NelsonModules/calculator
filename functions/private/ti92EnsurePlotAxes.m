%=============================================================================
function [state, ax] = ti92EnsurePlotAxes(mainFigure, state, kind)
  if strcmp(kind, 'graph')
    if ~ti92PlotPairIsValid(state.controls.graphFigure, state.controls.graphRenderFigure)
      state = ti92ClosePlotPair(state, 'graph');
      position = ti92FitPositionToScreen([160 120 720 500], [720 500]);
      [viewer, imageControl, traceLabel] = ...
      ti92CreatePlotViewer(mainFigure, position, 'graph');
      [renderer, ax] = ti92CreatePlotRenderer([700 410]);
      state.controls.graphFigure = viewer;
      state.controls.graphImageControl = imageControl;
      state.controls.graphRenderFigure = renderer;
      state.controls.graphAxes = ax;
      state.controls.graphTraceLabel = traceLabel;
      state.graphRenderFile = ti92PlotRenderFile(viewer, 'graph');
      monitor = ti92CreatePlotViewerMonitor(mainFigure, viewer, renderer, ...
      'graph', state.graphRenderFile);
      state.controls.graphViewerMonitorTimer = monitor;
      state = ti92StartViewerMonitor(mainFigure, state, viewer, monitor);
    end
    ax = state.controls.graphAxes;
  elseif strcmp(kind, 'surface')
    if ~ti92PlotPairIsValid(state.controls.surfaceFigure, state.controls.surfaceRenderFigure)
      state = ti92ClosePlotPair(state, 'surface');
      position = ti92FitPositionToScreen([190 140 760 540], [760 540]);
      [viewer, imageControl, traceLabel] = ...
      ti92CreatePlotViewer(mainFigure, position, 'surface');
      [renderer, ax] = ti92CreatePlotRenderer([740 460]);
      state.controls.surfaceFigure = viewer;
      state.controls.surfaceImageControl = imageControl;
      state.controls.surfaceRenderFigure = renderer;
      state.controls.surfaceAxes = ax;
      state.surfaceRenderFile = ti92PlotRenderFile(viewer, 'surface');
      monitor = ti92CreatePlotViewerMonitor(mainFigure, viewer, renderer, ...
      'surface', state.surfaceRenderFile);
      state.controls.surfaceViewerMonitorTimer = monitor;
      state = ti92StartViewerMonitor(mainFigure, state, viewer, monitor);
    end
    ax = state.controls.surfaceAxes;
  else
    if ~ti92PlotPairIsValid(state.controls.statisticsFigure, ...
        state.controls.statisticsRenderFigure)
      state = ti92ClosePlotPair(state, 'statistics');
      position = ti92FitPositionToScreen([220 160 720 500], [720 500]);
      [viewer, imageControl, traceLabel] = ...
      ti92CreatePlotViewer(mainFigure, position, 'statistics');
      [renderer, ax] = ti92CreatePlotRenderer([700 440]);
      state.controls.statisticsFigure = viewer;
      state.controls.statisticsImageControl = imageControl;
      state.controls.statisticsRenderFigure = renderer;
      state.controls.statisticsAxes = ax;
      state.statisticsRenderFile = ti92PlotRenderFile(viewer, 'statistics');
      monitor = ti92CreatePlotViewerMonitor(mainFigure, viewer, renderer, ...
      'statistics', state.statisticsRenderFile);
      state.controls.statisticsViewerMonitorTimer = monitor;
      state = ti92StartViewerMonitor(mainFigure, state, viewer, monitor);
    end
    ax = state.controls.statisticsAxes;
  end
end

function state = ti92StartViewerMonitor(mainFigure, state, viewer, monitor)
  data = viewer.UserData;
  data.MonitorTimer = monitor;
  viewer.UserData = data;
  mainFigure.UserData = state;
  start(monitor);
end
%=============================================================================
