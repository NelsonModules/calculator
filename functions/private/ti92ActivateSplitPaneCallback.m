%=============================================================================
function ti92ActivateSplitPaneCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  if strcmp(source.Tag, 'ti92SplitPane2')
    state.splitActivePane = 2;
  else
    state.splitActivePane = 1;
  end
  state = ti92UpdateSplitActive(state);
  fig.UserData = state;
end
%=============================================================================
