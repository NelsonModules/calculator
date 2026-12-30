%=============================================================================
function state = ti92HideApplications(state)
  if state.splitOpen
    state = ti92ShowSplitHome(state);
    return
  end
  state.appOpen = false;
  state.controls.tabs.Visible = 'off';
  state = ti92SetLcdMode(state, 'home');
end
%=============================================================================
