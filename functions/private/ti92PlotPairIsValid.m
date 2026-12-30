%=============================================================================
function result = ti92PlotPairIsValid(viewer, renderer)
  result = false;
  if isempty(viewer) || isempty(renderer)
    return
  end
  if ~isgraphics(viewer) || ~isgraphics(renderer)
    return
  end
  result = true;
end
%=============================================================================
