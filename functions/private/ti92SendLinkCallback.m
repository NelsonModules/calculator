%=============================================================================
function ti92SendLinkCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  try
    names = ti92SelectedLinkNames(state);
    if isempty(names)
      error('calculator:Ti:linkSelectionSelectAtLeastOne', 'Select at least one variable.');
    end
    [package, state] = ti92CreateLinkPackage(state, names, false);
    [file, path] = uiputfile({'*.nlnk', 'Link package'}, ...
      'Send variables', 'ti92_transfer.nlnk');
    if isequal(file, 0)
      return
    end
    ti92WriteLinkFile(fullfile(path, file), package);
    message = ['Sent ', int2str(numel(package.variables)), ' variables to ', file, '.'];
  catch e
    message = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  state = ti92RefreshLinkControls(state, message);
  fig.UserData = state;
end
%=============================================================================
