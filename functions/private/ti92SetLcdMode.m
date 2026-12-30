%=============================================================================
function state = ti92SetLcdMode(state, mode)
  showApplications = strcmpi(char(mode), 'apps');
  visibility = 'off';
  if showApplications
    visibility = 'on';
    state.lcdMode = 'apps';
    state.controls.history.Position = ti92ScaledPosition(state, [10 42 478 22]);
  else
    state.lcdMode = 'home';
    if state.customMenuEnabled
      state.controls.history.Position = ti92ScaledPosition(state, [10 64 478 98]);
    else
      state.controls.history.Position = ti92ScaledPosition(state, [10 42 478 120]);
    end
  end
  for k = 1:numel(state.controls.lcdApplicationControls)
    state.controls.lcdApplicationControls{k}.Visible = visibility;
  end
  customVisibility = 'off';
  if ~showApplications && state.customMenuEnabled
    customVisibility = 'on';
  end
  for k = 1:numel(state.controls.customMenuLcdLabels)
    state.controls.customMenuLcdLabels{k}.Visible = customVisibility;
  end
  ti92SetHistoryControl(state.controls.history, state.history);
end
%=============================================================================
