%=============================================================================
function ti92MemoryRefreshCallback(source, event)
  fig = ancestor(source, 'figure');
  state = ti92RefreshMemoryControls(fig.UserData);
  state.controls.status.Text = ti92StatusText(state, 'MEM');
  fig.UserData = state;
end
%=============================================================================
