%=============================================================================
function state = ti92ExitSplitScreen(state, showHome)
  if state.splitOpen
    state = ti92ReturnSplitPages(state);
  end
  state.controls.splitPanel1.Visible = 'off';
  state.controls.splitPanel2.Visible = 'off';
  state.splitOpen = false;
  state.splitMode = 'FULL';
  state.controls.modeSplitMode.Value = 'FULL';
  state.controls = ti92ConfigureSplitControls(state.controls);
  if isfield(state.layout, 'NormalPosition')
    fig = ancestor(state.controls.input, 'figure');
    fig.Position = ti92ConstrainWindowPosition(state.layout.NormalPosition);
    scale = min(fig.Position(3:4) ./ state.layout.DesignSize);
    state = ti92ApplyWindowScale(state, scale);
  end
  if showHome || strcmp(state.splitApp1, 'Home')
    state.appOpen = false;
    state.controls.tabs.Visible = 'off';
    state = ti92SetLcdMode(state, 'home');
    state.controls.status.Text = ti92StatusText(state, 'MAIN');
  else
    application = ti92FindApplication(state, state.splitApp1);
    state.controls.tabs.SelectedTab = application.Page;
    ti92UpdateApplicationTabContrast(state.controls.tabs);
    state.controls.tabs.Position = ti92ScaledPosition(state, [630 82 370 526]);
    state.controls.tabs.Visible = 'on';
    state.appOpen = true;
    state.controls.status.Text = ti92StatusText(state, application.Status);
  end
end
%=============================================================================
