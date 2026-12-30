%=============================================================================
function ti92SwitchSplitPane(source, event)
  fig = ancestor(source, 'figure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  if ~state.splitOpen
    state.controls.modeSplitStatus.Text = 'Split screen is not active.';
  else
    state.splitActivePane = 3 - state.splitActivePane;
    state = ti92UpdateSplitActive(state);
  end
  fig.UserData = state;
end
%=============================================================================
