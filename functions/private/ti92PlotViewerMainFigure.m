%=============================================================================
function mainFigure = ti92PlotViewerMainFigure(viewer)
  mainFigure = [];
  if isempty(viewer) || ~isgraphics(viewer)
    return
  end
  if strcmp(viewer.Tag, 'ti92App')
    mainFigure = viewer;
    return
  end
  data = viewer.UserData;
  if isstruct(data) && isfield(data, 'MainFigure')
    mainFigure = data.MainFigure;
  elseif ~isempty(data) && isgraphics(data)
    mainFigure = data;
  end
end
%=============================================================================
