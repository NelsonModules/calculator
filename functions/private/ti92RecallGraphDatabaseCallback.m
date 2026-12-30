%=============================================================================
function ti92RecallGraphDatabaseCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  try
    [state, message] = ti92RecallGraphDatabase( ...
    state, state.controls.graphDatabaseName.Value);
    state.controls.status.Text = ti92StatusText(state, 'GDB');
  catch e
    message = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  ti92SetGraphPreview(state.controls.graphPreview, message);
  fig.UserData = state;
end
%=============================================================================
