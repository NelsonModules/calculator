%=============================================================================
function ti92ClosePlotViewer(viewer, event)
  if isempty(viewer) || ~isgraphics(viewer)
    return
  end
  ti92StopPlotViewerTimer(viewer);
  delete(viewer);
end
%=============================================================================
