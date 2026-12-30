%=============================================================================
function state = ti92ShowApplication(state, page, name)
  if state.splitOpen
    state = ti92SetSplitApplication(state, page);
    return
  end
  state.controls.tabs.SelectedTab = page;
  ti92UpdateApplicationTabContrast(state.controls.tabs);
  state = ti92ApplyPageScale(state, page);
  state.controls.tabs.Position = ti92ScaledPosition(state, [630 82 370 526]);
  state.controls.tabs.Visible = 'on';
  state.appOpen = true;
  state = ti92SetLcdMode(state, 'home');
  state.controls.status.Text = ti92StatusText(state, name);
end
%=============================================================================
