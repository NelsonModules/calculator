%=============================================================================
function ti92StopPlotViewerTimer(viewer)
  if isempty(viewer) || ~isgraphics(viewer)
    return
  end
  data = viewer.UserData;
  if ~isstruct(data)
    return
  end
  names = {'ResizeTimer', 'MonitorTimer'};
  for k = 1:numel(names)
    if isfield(data, names{k})
      ti92StopOnePlotTimer(data.(names{k}));
    end
  end
end

function ti92StopOnePlotTimer(value)
  ti92StopTimer(value);
end
%=============================================================================
