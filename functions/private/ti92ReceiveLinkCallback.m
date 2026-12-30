%=============================================================================
function ti92ReceiveLinkCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  [file, path] = uigetfile({'*.nlnk', 'Link package'}, 'Receive variables');
  if isequal(file, 0)
    return
  end
  try
    package = ti92ReadLinkFile(fullfile(path, file));
    policy = state.controls.linkConflict.Value;
    keepFolders = state.controls.linkIncludeFolders.Value;
    [state, report] = ti92ApplyLinkPackage(state, package, policy, keepFolders);
    message = ti92LinkReportText(report);
    state = ti92RefreshVariableControls(state, '', message);
    state.controls.status.Text = ti92StatusText(state, 'LINK');
  catch e
    message = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  state = ti92RefreshLinkControls(state, message);
  fig.UserData = state;
end
%=============================================================================
