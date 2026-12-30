%=============================================================================
function ti92OpenSessionCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig . UserData;
  [file, path] = uigetfile('*.nh5', 'Open calculator session');
  if isequal(file, 0)
    return
  end
  try
    session = ti92ReadSessionFile(fullfile(path, file));
    state = ti92ApplySession(state, session);
    state.controls.sessionStatus.Text = ['Opened ', file];
    state.controls.status.Text = ti92StatusText(state, 'MODE');
  catch e
    state.controls.sessionStatus.Text = e.message;
    state.controls.status.Text = ti92StatusText(state, 'ERROR');
  end
  fig . UserData = state;
end
%=============================================================================
