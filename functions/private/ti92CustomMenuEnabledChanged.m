%=============================================================================
function ti92CustomMenuEnabledChanged(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  state.customMenuEnabled = source.Value;
  state.controls.customMenuPopup.Visible = 'off';
  state = ti92RefreshFunctionKeys(state);
  if state.customMenuEnabled
    text = 'Custom F1-F8 menu active.';
  else
    text = 'Normal F1-F8 menu active.';
  end
  state.controls.customMenuStatus.Text = text;
  state.controls.status.Text = ti92StatusText(state, 'CUSTOM');
  fig.UserData = state;
end
%=============================================================================
