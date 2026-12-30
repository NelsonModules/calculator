%=============================================================================
function ti92SplitControlChanged(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.controls = ti92ConfigureSplitControls(state.controls);
  fig.UserData = state;
end
%=============================================================================
