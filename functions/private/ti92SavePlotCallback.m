%=============================================================================
function ti92SavePlotCallback(source, event)
  plotFigure = ancestor(source, 'figure');
  renderFigure = ti92PlotRenderFigure(plotFigure);
  [file, path] = uiputfile({'*.png', 'PNG image'; '*.pdf', 'PDF document'; ...
  '*.svg', 'SVG image'}, 'Save calculator plot', 'ti92_plot.png');
  if isequal(file, 0)
    return
  end
  try
    saveas(renderFigure, fullfile(path, file));
  catch e
    mainFigure = ti92PlotViewerMainFigure(plotFigure);
    if isgraphics(mainFigure)
      state = mainFigure.UserData;
      state = ti92AppendHistory(state, 'plot export', e.message);
      state.controls.status.Text = ti92StatusText(state, 'ERROR');
      mainFigure.UserData = state;
    end
  end
end

function renderFigure = ti92PlotRenderFigure(plotFigure)
  renderFigure = plotFigure;
  if isempty(plotFigure) || ~isgraphics(plotFigure) || strcmp(plotFigure.Tag, 'ti92App')
    return
  end
  mainFigure = ti92PlotViewerMainFigure(plotFigure);
  if isempty(mainFigure) || ~isgraphics(mainFigure)
    return
  end
  state = mainFigure.UserData;
  if strcmp(plotFigure.Tag, 'ti92GraphViewer')
    name = 'graphRenderFigure';
  elseif strcmp(plotFigure.Tag, 'ti92SurfaceViewer')
    name = 'surfaceRenderFigure';
  else
    name = 'statisticsRenderFigure';
  end
  if isfield(state.controls, name)
    candidate = state.controls.(name);
    if ~isempty(candidate) && isgraphics(candidate)
      renderFigure = candidate;
    end
  end
end
%=============================================================================
