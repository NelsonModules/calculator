%=============================================================================
function ti92ClearHistoryCallback(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig . UserData;
  state = ti92ClearHomeState(state, 'History cleared.');
  state.controls.status.Text = ti92StatusText(state, 'MAIN');
  fig . UserData = state;
end
%=============================================================================
