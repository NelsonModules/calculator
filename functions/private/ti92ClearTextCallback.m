%=============================================================================
function ti92ClearTextCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  state.controls.textDocument.Value = {''};
  state.controls.textStatus.Text = 'Document cleared';
  state.controls.status.Text = ti92StatusText(state, 'TEXT');
  fig . UserData = state;
end
%=============================================================================
