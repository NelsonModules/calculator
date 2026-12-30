%=============================================================================
function ti92TableGraphLinkChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  state.tableGraphLink = source.Value;
  state = ti92ClearTableValues(state, 'Graph-table link changed.');
  state.controls.status.Text = ti92StatusText(state, 'TABLE');
  fig.UserData = state;
end
%=============================================================================
