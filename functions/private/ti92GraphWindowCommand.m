%=============================================================================
function ti92GraphWindowCommand(source, action)
  sourceFigure = ancestor(source, 'figure');
  if isempty(sourceFigure) && isgraphics(source) && strcmp(source.Type, 'figure')
    sourceFigure = source;
  end
  mainFigure = ti92PlotViewerMainFigure(sourceFigure);
  if isempty(mainFigure) || ~isgraphics(mainFigure)
    return
  end
  state = mainFigure.UserData;
  try
    if strcmp(action, 'box')
      ti92StartZoomBox(sourceFigure, mainFigure);
      return
    elseif strcmp(action, 'in')
      zoom(state.controls.graphAxes, 1.5);
    elseif strcmp(action, 'out')
      zoom(state.controls.graphAxes, 1 / 1.5);
    elseif strcmp(action, 'reset')
      xlim(state.controls.graphAxes, state.graphOriginalXLim);
      ylim(state.controls.graphAxes, state.graphOriginalYLim);
    elseif strcmp(action, 'function')
      state = ti92GraphNextFunction(state);
    else
      state = ti92GraphTraceStep(state, action);
    end
    state.controls.status.Text = ti92StatusText(state, 'TRACE');
    ti92RefreshPlotViewer(state, 'graph');
  catch e
    ti92SetControlText(state.controls.graphTraceLabel, e.message);
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  mainFigure.UserData = state;
end
%=============================================================================
