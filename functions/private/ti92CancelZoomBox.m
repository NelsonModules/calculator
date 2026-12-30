%=============================================================================
function cancelled = ti92CancelZoomBox(viewer)
  cancelled = false;
  data = viewer.UserData;
  if ~isstruct(data) || ~isfield(data, 'ZoomBoxActive') || ~data.ZoomBoxActive
    return
  end
  data.ZoomBoxActive = false;
  data.ZoomBoxFirst = [];
  viewer.UserData = data;
  mainFigure = ti92PlotViewerMainFigure(viewer);
  if ~isempty(mainFigure) && isgraphics(mainFigure)
    state = mainFigure.UserData;
    ti92SetControlText(state.controls.graphTraceLabel, 'ZoomBox cancelled');
    state.controls.status.Text = ti92StatusText(state, 'GRAPH');
    mainFigure.UserData = state;
  end
  cancelled = true;
end
%=============================================================================
