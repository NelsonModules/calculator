%=============================================================================
function ti92InsertCustomMenuItem(source, event)
  fig = ancestor(source, 'figure');
  state = fig.UserData;
  item = char(state.controls.customMenuItems.Value);
  state.controls.customMenuPopup.Visible = 'off';
  fig.UserData = state;
  ti92KeyPressed(state.controls.input, event, item);
end
%=============================================================================
