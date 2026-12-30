%=============================================================================
function ti92RefreshLinkCallback(source, event)
  fig = ancestor(source, 'figure');
  state = ti92RefreshLinkControls(fig.UserData, 'Variable list refreshed.');
  fig.UserData = state;
end
%=============================================================================
