%=============================================================================
function ti92SurfaceViewCommand(source, action)
  surfaceFigure = ancestor(source, 'figure');
  if isempty(surfaceFigure) && isgraphics(source) && strcmp(source.Type, 'figure')
    surfaceFigure = source;
  end
  mainFigure = ti92PlotViewerMainFigure(surfaceFigure);
  if isempty(mainFigure) || ~isgraphics(mainFigure)
    return
  end
  state = mainFigure.UserData;
  if ~isfield(state, 'surfaceView')
    state.surfaceView = [-37.5 30];
  end
  if strcmp(action, 'left')
    state.surfaceView(1) = state.surfaceView(1) - 10;
  elseif strcmp(action, 'right')
    state.surfaceView(1) = state.surfaceView(1) + 10;
  elseif strcmp(action, 'up')
    state.surfaceView(2) = min(90, state.surfaceView(2) + 10);
  elseif strcmp(action, 'down')
    state.surfaceView(2) = max(-90, state.surfaceView(2) - 10);
  else
    state.surfaceView = [-37.5 30];
  end
  view(state.controls.surfaceAxes, state.surfaceView);
  state.controls.status.Text = ti92StatusText(state, '3D');
  ti92RefreshPlotViewer(state, 'surface');
  mainFigure.UserData = state;
end
%=============================================================================
