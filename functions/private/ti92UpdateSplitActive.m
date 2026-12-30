%=============================================================================
function state = ti92UpdateSplitActive(state)
  activeColor = [0.88 0.67 0.22];
  idleColor = [0.42 0.48 0.48];
  for pane = 1:2
    panel = state.controls.(['splitPanel', int2str(pane)]);
    button = state.controls.(['splitActivate', int2str(pane)]);
    name = state.(['splitApp', int2str(pane)]);
    button.Text = [int2str(pane), '  ', name];
    panel.BorderColor = idleColor;
    panel.BorderWidth = 2;
    button.FontWeight = 'normal';
    if pane == state.splitActivePane
      panel.BorderColor = activeColor;
      panel.BorderWidth = 4;
      button.FontWeight = 'bold';
    end
  end
  active = ti92FindApplication(state, ...
    state.(['splitApp', int2str(state.splitActivePane)]));
  state.controls.status.Text = ti92StatusText(state, active.Status);
  state.controls.modeSplitStatus.Text = ...
    ['Pane ', int2str(state.splitActivePane), ' active.'];
end
%=============================================================================
