%=============================================================================
function ti92CommitPlotViewerResize(resizeTimer, event, viewer)
  if isempty(viewer) || ~isgraphics(viewer)
    ti92DeletePlotViewerTimer(resizeTimer);
    return
  end
  data = viewer.UserData;
  data.ResizeTimer = [];
  viewer.UserData = data;
  mainFigure = data.MainFigure;
  if ~isempty(mainFigure) && isgraphics(mainFigure)
    ti92RefreshPlotViewer(mainFigure.UserData, data.Kind);
  end
  ti92DeletePlotViewerTimer(resizeTimer);
end

function ti92DeletePlotViewerTimer(resizeTimer)
  ti92StopTimer(resizeTimer);
end
%=============================================================================
