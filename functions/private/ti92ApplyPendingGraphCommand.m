%=============================================================================
function ti92ApplyPendingGraphCommand(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  if ~isfield(state, 'graphCommandRefresh') || ~state.graphCommandRefresh
    return
  end
  target = 'graph';
  afterPlot = '';
  if isfield(state, 'graphCommandTarget')
    target = state.graphCommandTarget;
  end
  if isfield(state, 'graphCommandAfterPlot')
    afterPlot = state.graphCommandAfterPlot;
  end
  state.graphCommandRefresh = false;
  state.graphCommandTarget = '';
  state.graphCommandAfterPlot = '';
  fig.UserData = state;
  if strcmp(target, 'advanced')
    ti92AdvancedPlotCallback(source, event);
  else
    ti92Plot2DCallback(source, event);
  end
  if strcmp(afterPlot, 'trace')
    state = fig.UserData;
    state = ti92GraphTraceStep(state, 'current');
    state.controls.status.Text = ti92StatusText(state, 'TRACE');
    ti92RefreshPlotViewer(state, 'graph');
    fig.UserData = state;
  elseif strcmp(afterPlot, 'zoombox')
    state = fig.UserData;
    ti92StartZoomBox(state.controls.graphFigure, fig);
  end
end
%=============================================================================
