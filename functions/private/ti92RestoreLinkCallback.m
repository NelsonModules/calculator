%=============================================================================
function ti92RestoreLinkCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  [file, path] = uigetfile({'*.nlnk', 'Link backup'}, 'Restore calculator backup');
  if isequal(file, 0)
    return
  end
  try
    package = ti92ReadLinkFile(fullfile(path, file));
    state = ti92RestoreLinkPackage(state, package);
    message = ['Backup restored: ', file, '.'];
    state.controls.status.Text = ti92StatusText(state, 'LINK');
  catch e
    message = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  state = ti92RefreshLinkControls(state, message);
  fig.UserData = state;
end
%=============================================================================
