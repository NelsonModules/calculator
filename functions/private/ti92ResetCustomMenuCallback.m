%=============================================================================
function ti92ResetCustomMenuCallback(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  state.customMenuDefinitions = ti92DefaultCustomMenu();
  state.controls.customMenuTable.Data = ...
  ti92CustomMenuData(state.customMenuDefinitions);
  state = ti92RefreshFunctionKeys(state);
  state.controls.customMenuStatus.Text = 'Default custom menu restored.';
  state.controls.status.Text = ti92StatusText(state, 'CUSTOM');
  fig.UserData = state;
end
%=============================================================================
