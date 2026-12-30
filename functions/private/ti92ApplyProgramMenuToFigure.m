%=============================================================================
function ti92ApplyProgramMenuToFigure(definitions, enabled)
  if evalin('base', 'exist(''ti92__programFigure'', ''var'')') == 0
    return
  end
  fig = evalin('base', 'ti92__programFigure');
  if isempty(fig) || ~isgraphics(fig)
    return
  end
  state = fig.UserData;
  state.customMenuDefinitions = definitions;
  state.customMenuEnabled = enabled;
  state.controls.customMenuToggle.Value = enabled;
  state.controls.customMenuTable.Data = ti92CustomMenuData(definitions);
  state.controls.customMenuPopup.Visible = 'off';
  if enabled
    state.controls.customMenuStatus.Text = 'Custom F1-F8 menu active.';
  else
    state.controls.customMenuStatus.Text = 'Normal F1-F8 menu active.';
  end
  state = ti92RefreshFunctionKeys(state);
  fig.UserData = state;
end
%=============================================================================
