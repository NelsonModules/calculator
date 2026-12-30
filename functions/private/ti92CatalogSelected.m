%=============================================================================
function ti92CatalogSelected(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  value = source.Value;
  state.controls.catalogInfo.Value = ti92SplitLines(ti92CatalogDescription(value));
  fig . UserData = state;
end
%=============================================================================
