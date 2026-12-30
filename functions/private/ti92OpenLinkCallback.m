%=============================================================================
function ti92OpenLinkCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  state = ti92RefreshLinkControls(state, 'Ready to transfer.');
  state = ti92ShowApplication(state, state.controls.linkTab, 'LINK');
  fig.UserData = state;
end
%=============================================================================
