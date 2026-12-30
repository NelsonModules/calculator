%=============================================================================
function ti92BackupLinkCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  try
    info = ti92WorkspaceVariableInfo();
    [package, state] = ti92CreateLinkPackage(state, {info.name}, true);
    [file, path] = uiputfile({'*.nlnk', 'Link backup'}, ...
      'Backup calculator', 'ti92_backup.nlnk');
    if isequal(file, 0)
      return
    end
    ti92WriteLinkFile(fullfile(path, file), package);
    message = ['Backup saved: ', file, '.'];
  catch e
    message = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  state = ti92RefreshLinkControls(state, message);
  fig.UserData = state;
end
%=============================================================================
