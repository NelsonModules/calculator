%=============================================================================
function ti92SaveSessionCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [file, path] = uiputfile('*.nh5', 'Save calculator session', 'ti92_session.nh5');
  if isequal(file, 0)
    return
  end
  try
    session = ti92CaptureSession(state);
    ti92WriteSessionFile(fullfile(path, file), session);
    state.controls.sessionStatus.Text = ['Saved ', file];
    state.controls.status.Text = ti92StatusText(state, 'MODE');
  catch e
    state.controls.sessionStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
